From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sun, 14 Jul 2024 14:48:14 +0000
Message-ID: <326785.rc1677150132@nixpkgs.nixlore.dev>
In-Reply-To: <326785.rc1677100522@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev> <326785.rc1677100522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#discussion_r1677150132
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -1,14 +1,34 @@
> [...]
> +      # Non-NuGet.org sources might not have a signature file.
> +      fixupPhase = ''
> +        runHook preFixup
> +        if zip --show-files "$out" | grep --quiet --line-regexp '[[:space:]]\+\.signature\.p7s'; then
> +          local tmp_file
> +          tmp_file=$(mktemp tmp-XXXXXXXX.zip)
> +          cp "$out" "$tmp_file"
> +          zip -d "$tmp_file" .signature.p7s

```
diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
index a9661b4274c8..3a739b72265b 100644
--- a/pkgs/build-support/dotnet/make-nuget-deps/default.nix
+++ b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
@@ -13,7 +13,11 @@ linkFarmFromDrvs "${name}-nuget-deps" (nugetDeps {
       };
       dontUnpack = true;
       nativeBuildInputs = [ zip ];
-      installPhase = "cp $src $out";
+      installPhase = ''
+        runHook preInstall
+        install -Dm644 "$src" "$out"
+        runHook postInstall
+      '';
       # NuGet.org edits packages by signing them during upload, which makes
       # those packages nondeterministic depending on which source you
       # get them from. We fix this by stripping out the signature file.
@@ -22,11 +26,7 @@ linkFarmFromDrvs "${name}-nuget-deps" (nugetDeps {
       fixupPhase = ''
         runHook preFixup
         if zip --show-files "$out" | grep --quiet --line-regexp '[[:space:]]\+\.signature\.p7s'; then
-          local tmp_file
-          tmp_file=$(mktemp tmp-XXXXXXXX.zip)
-          cp "$out" "$tmp_file"
-          zip -d "$tmp_file" .signature.p7s
-          mv "$tmp_file" "$out"
+          zip -d "$out" .signature.p7s
         fi
         runHook postFixup
       '';
```

this seems to work for me.  is it something darwin specific that's failing?
