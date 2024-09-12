From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amneziawg-tools: init at 1.0.20240213
Date: Thu, 12 Sep 2024 20:23:01 +0000
Message-ID: <331582.rc1757534579@nixpkgs.nixlore.dev>
In-Reply-To: <331582.patch.01b13b9a3642@nixpkgs.nixlore.dev>
References: <331582@nixpkgs.nixlore.dev> <331582.patch.01b13b9a3642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331582#discussion_r1757534579
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amneziawg-tools/package.nix b/pkgs/by-name/am/amneziawg-tools/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +        # Which firewall and resolvconf implementations to use should be determined by the
> +        # environment, we provide the "default" ones as fallback.
> +        wrapProgram $f \
> +          --prefix PATH : ${
> +            lib.makeBinPath [
> +              procps
> +              iproute2
> +            ]

When starting the `systemd` unit, `awg-quick` complained about `readlink` missing. I added `coreutils` here to resolve it.
