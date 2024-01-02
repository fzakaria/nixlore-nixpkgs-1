From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: Use top-level ports in config check when needed
Date: Tue, 02 Jan 2024 10:51:16 +0000
Message-ID: <275633.c1873872653@nixpkgs.nixlore.dev>
In-Reply-To: <275633@nixpkgs.nixlore.dev>
References: <275633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275633#issuecomment-1873872653
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lol, I automatically added the Nix-required `;` in the shell script.

```
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 237ab28a49a6..39793922ab51 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -679,7 +679,7 @@ in
               (port: "sshd -G -T -C ${escapeShellArg "laddr=${la.addr},lport=${toString port}"} -f ${sshconf} > /dev/null")
               (if la.port != null then [ la.port ] else cfg.ports)
           )
-          cfg.listenAddresses};
+          cfg.listenAddresses}
         touch $out
       '')
     ];
```

Will amend with the fix.
