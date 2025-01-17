From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-cli: init at 0.10.7
Date: Fri, 17 Jan 2025 14:53:14 +0000
Message-ID: <373754.rc1920309590@nixpkgs.nixlore.dev>
In-Reply-To: <373754.rc1915402917@nixpkgs.nixlore.dev>
References: <373754@nixpkgs.nixlore.dev> <373754.rc1915402917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373754#discussion_r1920309590
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-cli/package.nix b/pkgs/by-name/st/stalwart-cli/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  versionCheckHook,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "stalwart-cli";
> +  version = "0.11.1";
> +
> +  src = fetchFromGitHub {

You might be interested in setting `buildAndTestSubdir = "crates/cli";` which should automatically only build the cli similar to adding the --package option
