From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pint: init at 0.51.0
Date: Sat, 09 Dec 2023 10:57:29 +0000
Message-ID: <272939.rc1421397313@nixpkgs.nixlore.dev>
In-Reply-To: <272939.rc1421395219@nixpkgs.nixlore.dev>
References: <272939@nixpkgs.nixlore.dev> <272939.rc1421395219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272939#discussion_r1421397313
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pint/package.nix b/pkgs/by-name/pi/pint/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  subPackages = [ "cmd/pint" ];
> +
> +  CGO_ENABLED = 0;
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

I understand this flag is best for reproducibility but it is a very opinionated choice and is not widely used in nixpkgs. If you don't mind I prefer not to add it as it is more a Go toolchain "problem", what do you think?
