From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Renaming error: option `services.forgejo.settings.DEFAULT.APP_NAME' does not exist.
Date: Fri, 03 Jan 2025 22:45:17 +0000
Message-ID: <370728.c2569904249@nixpkgs.nixlore.dev>
In-Reply-To: <370728@nixpkgs.nixlore.dev>
References: <370728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370728#issuecomment-2569904249
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to reproduce this with both Lix and Nix (`2.24.11`, in a VM).

Can you try to find a reproducer by modifying the VM test (preferred), or could you maybe share more of your config?

```diff
diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
index 392b380b21c9..d5fb9b7e38f6 100644
--- a/nixos/tests/forgejo.nix
+++ b/nixos/tests/forgejo.nix
@@ -65,6 +65,7 @@ let
           {
             virtualisation.memorySize = 2047;
             services.forgejo = {
+              appName = "test";
               enable = true;
               package = forgejoPackage;
               database = { inherit type; };
```

```bash
# nix-instantiate -A nixosTests.forgejo.sqlite3
trace: evaluation warning: The option `services.forgejo.appName' defined in `makeTest parameters' has been renamed to `services.forgejo.settings.DEFAULT.APP_NAME'.
trace: evaluation warning: The option `services.forgejo.appName' defined in `makeTest parameters' has been renamed to `services.forgejo.settings.DEFAULT.APP_NAME'.
trace: evaluation warning: The option `services.forgejo.appName' defined in `makeTest parameters' has been renamed to `services.forgejo.settings.DEFAULT.APP_NAME'.
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/dwajxhzp1ngzsnxk6vr6c3lspxhlv8hc-vm-test-run-forgejo-sqlite3.drv
```
