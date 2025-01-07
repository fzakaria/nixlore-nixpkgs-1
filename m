From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashy-ui: Pin nodejs to a supported version
Date: Tue, 07 Jan 2025 21:31:37 +0000
Message-ID: <371920.rc1906065125@nixpkgs.nixlore.dev>
In-Reply-To: <371920.patch.a586f499ab36@nixpkgs.nixlore.dev>
References: <371920@nixpkgs.nixlore.dev> <371920.patch.a586f499ab36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371920#discussion_r1906065125
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dashy-ui/package.nix b/pkgs/by-name/da/dashy-ui/package.nix
> @@ -41,9 +45,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    yarnConfigHook
> +    (yarnConfigHook.override {
> +      fixup-yarn-lock = fixup-yarn-lock.override {
> +        nodejs-slim = nodejs-slim_20;
> +      };
> +      prefetch-yarn-deps = prefetch-yarn-deps.override {
> +        nodejs-slim = nodejs-slim_20;
> +      };

`fixup-yarn-lock` and `prefetch-yarn-deps` don't technically need to be pinned to `nodejs-slim_20` (I tried omitting that part and the resulting files were identical), but I figure it's probably better to stick to one major node version in case future updates (be it to `dashy` or `nodejs`) are problematic with mixed node versions.
