From: "dvcorreia" <dvcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enry: init at 1.3.0
Date: Tue, 01 Jul 2025 08:57:16 +0000
Message-ID: <421357.rc2176906875@nixpkgs.nixlore.dev>
In-Reply-To: <421357.rc2176572747@nixpkgs.nixlore.dev>
References: <421357@nixpkgs.nixlore.dev> <421357.rc2176572747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421357#discussion_r2176906875
X-GitHub-Login: dvcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/enry/package.nix b/pkgs/by-name/en/enry/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    hash = "sha256-JSYOCdWZnCM4Kq3EFkS7XZ5n0ahkR+A8omI4z1S45z8=";
> +  };
> +
> +  vendorHash = "sha256-tUDhpeXlKpo1jnNyk0U3CcXroOlv7lHVUxc1wAnysG4=";
> +
> +  ldflags = [
> +    "-X main.version=${version}"
> +    "-X main.commit=${commitHash}"

I tried this in the past and for a moment I thought this had changed, but it didn't work 😞 
looking `fetchFromGithub`, we can either specify the tag or the rev. If we set the tag, the rev will not be the commit hash but, in this case, `refs/tags/v1.3.0`.
https://github.com/NixOS/nixpkgs/blob/61ac9bb9fdbeaf8e4ac827ef99a9fc06173c697c/pkgs/build-support/fetchgithub/default.nix#L110

I would like to keep the tag and not pin to the commit hash. The idea was to keep the binary as close as the one distributed by the maintainer. What do you think?
