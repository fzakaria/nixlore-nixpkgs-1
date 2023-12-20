From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: Use top-level ports in config check when needed
Date: Wed, 20 Dec 2023 13:11:34 +0000
Message-ID: <275633.c1864450431@nixpkgs.nixlore.dev>
In-Reply-To: <275633@nixpkgs.nixlore.dev>
References: <275633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275633#issuecomment-1864450431
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternately, the `lport=` line could just be removed if there is no port specified, right? Like

```patch
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 237ab28a49a6..c6b63eb7423a 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -675,10 +675,8 @@ in
           cfg.ports}
         ${concatMapStringsSep "\n"
           (la:
-            concatMapStringsSep "\n"
-              (port: "sshd -G -T -C ${escapeShellArg "laddr=${la.addr},lport=${toString port}"} -f ${sshconf} > /dev/null")
-              (if la.port != null then [ la.port ] else cfg.ports)
-          )
+            let port = optionalString (la.port != null) ",lport=${toString la.port}";
+            in "sshd -G -T -C ${escapeShellArg "laddr=${la.addr}${port}"} -f ${sshconf} > /dev/null")
           cfg.listenAddresses};
         touch $out
       '')

```
