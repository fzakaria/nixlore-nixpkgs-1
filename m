From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gk-cli: 2.1.2 -> 3.0.9
Date: Sat, 14 Jun 2025 00:07:12 +0000
Message-ID: <415707.r2926848838@nixpkgs.nixlore.dev>
In-Reply-To: <415707@nixpkgs.nixlore.dev>
References: <415707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415707#pullrequestreview-2926848838
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a "solution" but this smells fishy to me. You really should communicate with upstream about the hanging

:clipboard: proposed patch
```patch
diff --git a/pkgs/by-name/gk/gk-cli/package.nix b/pkgs/by-name/gk/gk-cli/package.nix
index bb672d7307cc..510184435af2 100644
--- a/pkgs/by-name/gk/gk-cli/package.nix
+++ b/pkgs/by-name/gk/gk-cli/package.nix
@@ -33,6 +33,15 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';

+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    # We use timeout because gk hangs instead of closing in the sandbox
+    # We use 3 different homes since the timeouts make gk/dgraph/badger create corrupt caches
+    installShellCompletion --cmd gk \
+      --bash <(HOME=$(mktemp -d) timeout 3 $out/bin/gk completion bash 2>/dev/null) \
+      --fish <(HOME=$(mktemp -d) timeout 3 $out/bin/gk completion fish 2>/dev/null) \
+      --zsh <(HOME=$(mktemp -d) timeout 3 $out/bin/gk completion zsh 2>/dev/null)
+  '';
+
   passthru = {
     sources =
       let
```
_How to apply (pick either):_

a. `curl -L "https://gist.github.com/pbsds/ee6e68d8d4d1f8c72a17ac9d7e20e771/raw" | git apply`
b. copy the patch above, run `git apply`, paste (typically `ctrl-shift-v`), press enter, then end the input with `ctrl-d`
