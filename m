From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumafly: use dotnet sdk 9 as sdk 7 has been marked insecure
Date: Thu, 12 Dec 2024 15:13:38 +0000
Message-ID: <360640.c2539240883@nixpkgs.nixlore.dev>
In-Reply-To: <360640@nixpkgs.nixlore.dev>
References: <360640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360640#issuecomment-2539240883
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rohanssrao could we do this:

```diff
diff --git a/pkgs/by-name/lu/lumafly/package.nix b/pkgs/by-name/lu/lumafly/package.nix
index 8a05f70ba1c0..910ab26ab4bf 100644
--- a/pkgs/by-name/lu/lumafly/package.nix
+++ b/pkgs/by-name/lu/lumafly/package.nix
@@ -39,8 +39,10 @@ buildDotnetModule rec {
     #!nix-shell --pure -i bash -p bash nix nix-update git cacert
     set -eo pipefail
 
+    prev_version=$(nix eval --raw -f. lumafly.version)
     nix-update lumafly
-    $(nix-build . -A lumafly.fetch-deps --no-out-link)
+    [[ $(nix eval --raw -f. lumafly.version) == "$prev_version" ]] ||
+      $(nix-build . -A lumafly.fetch-deps --no-out-link)
   '';
 
   runtimeDeps = [
```

to avoid running fetch-deps when the package is up to date?  I did some testing and it seems to work okay.
