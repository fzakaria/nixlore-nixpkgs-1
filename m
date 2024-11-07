From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: init
Date: Thu, 07 Nov 2024 06:41:15 +0000
Message-ID: <354029.rc1832136002@nixpkgs.nixlore.dev>
In-Reply-To: <354029.patch.9e6ece3ee14c@nixpkgs.nixlore.dev>
References: <354029@nixpkgs.nixlore.dev> <354029.patch.9e6ece3ee14c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354029#discussion_r1832136002
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +}:
> +python3Packages.buildPythonApplication {
> +  pname = "nixos-rebuild-ng";
> +  version = "0.1.0";
> +  src = ./src;
> +  pyproject = true;
> +
> +  nativeBuildInputs = [

I think we want to use buildPythonApplication's `build-system` attribute instead of `nativeBuildInputs`
