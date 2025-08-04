From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vault-agent: make template value optional
Date: Mon, 04 Aug 2025 21:47:37 +0000
Message-ID: <283534.c3152494935@nixpkgs.nixlore.dev>
In-Reply-To: <283534@nixpkgs.nixlore.dev>
References: <283534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283534#issuecomment-3152494935
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How was this tested, @FliegendeWurst and @pingiun?

Going back in time by checking out this revision (e9ab2de5ed0d1ce725dbc8b6fe6161264f513416) and patching `nixos/tests/vault-agent.nix` to not include `template`, which causes `template = null` in the resulting JSON, literally prevents `vault-agent` from starting:

```
vault[869]: error loading configuration from /nix/store/l4l2s8pr95j9hz850v0vqn0l9wly81b7-example.json: error parsing 'template': error converting config
systemd[1]: vault-agent-example.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: vault-agent-example.service: Failed with result 'exit-code'.
```

Also, @FliegendeWurst, is there a reason why you did not ping https://github.com/NixOS/nixpkgs/blob/e9ab2de5ed0d1ce725dbc8b6fe6161264f513416/nixos/modules/services/security/vault-agent.nix#L126 for this?

Proper fix for this is in #431031.

---

```diff
diff --git a/nixos/tests/vault-agent.nix b/nixos/tests/vault-agent.nix
index dc86c829b67a..3aea91dbd2bd 100644
--- a/nixos/tests/vault-agent.nix
+++ b/nixos/tests/vault-agent.nix
@@ -11,16 +11,6 @@ import ./make-test-python.nix ({ pkgs, ... }: {
           config.token_file_path = pkgs.writeText "vault-token" config.environment.variables.VAULT_TOKEN;
         }];
       }];
-
-      template = [{
-        contents = ''
-          {{- with secret "secret/example" }}
-          {{ .Data.data.key }}"
-          {{- end }}
-        '';
-        perms = "0600";
-        destination = "/example";
-      }];
     };
 
     services.vault = {
```
