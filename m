From: "wr7" <wr7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glsl_analyzer: init at 1.4.5
Date: Sat, 27 Apr 2024 12:26:23 +0000
Message-ID: <295076.rc1581822303@nixpkgs.nixlore.dev>
In-Reply-To: <295076.rc1581819045@nixpkgs.nixlore.dev>
References: <295076@nixpkgs.nixlore.dev> <295076.rc1581819045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295076#discussion_r1581822303
X-GitHub-Login: wr7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glsl_analyzer/package.nix b/pkgs/by-name/gl/glsl_analyzer/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +let stdenv = if pkgs.stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else pkgs.stdenv; in
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "glsl_analyzer";
> +  version = "1.4.4";
> +
> +  src = fetchgit {

I've switched to `fetchFromGitHub`, but glsl_analyzer does not compile without `leaveDotGit` because it reads the commit hash for use in `glsl_analyzer --version`. This is also why `gitMinimal` is in `nativeBuildInputs`.
