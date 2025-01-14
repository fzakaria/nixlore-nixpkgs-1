From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-cli: init at 0.10.7
Date: Tue, 14 Jan 2025 18:23:13 +0000
Message-ID: <373754.rc1915402917@nixpkgs.nixlore.dev>
In-Reply-To: <373754.patch.9d514ed45c99@nixpkgs.nixlore.dev>
References: <373754@nixpkgs.nixlore.dev> <373754.patch.9d514ed45c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373754#discussion_r1915402917
X-GitHub-Login: xanderio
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

We should maybe use `stalwart-mail.src` instead of specifying this our self. This would make sure that the CLI and server version are always in sync. A similar thing sould be done for the version attr.
