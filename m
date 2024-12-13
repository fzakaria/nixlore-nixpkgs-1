From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bashrun2: init at 0.2.6
Date: Fri, 13 Dec 2024 23:43:27 +0000
Message-ID: <364952.rc1884655027@nixpkgs.nixlore.dev>
In-Reply-To: <364952.patch.6118a3d758d1@nixpkgs.nixlore.dev>
References: <364952@nixpkgs.nixlore.dev> <364952.patch.6118a3d758d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364952#discussion_r1884655027
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bashrun2/package.nix b/pkgs/by-name/ba/bashrun2/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "bashrun2";
> +  version = "0.2.6-unstable-2024-12-09";
> +
> +  src = fetchFromGitHub {
> +    owner = "Dopplerian"; # Using my repo since I did a small fix for this to work in NixOS. If it gets merged, this can be changed to hbekel's original repo.

You should still fetch from the original repo (ideally using a tag), and apply the patches needed for NixOS similar to what you do below.

Looking at your repo, it is a one line change so there should be no issue, but if you prefer you can place a patch file in the folder similar to the example here - https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/development/compilers/go/1.22.nix#L71
