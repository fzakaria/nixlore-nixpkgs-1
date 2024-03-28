From: "rsniezek" <rsniezek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: init at 1.0.1
Date: Thu, 28 Mar 2024 10:19:17 +0000
Message-ID: <296127.rc1542657545@nixpkgs.nixlore.dev>
In-Reply-To: <296127.rc1542639397@nixpkgs.nixlore.dev>
References: <296127@nixpkgs.nixlore.dev> <296127.rc1542639397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296127#discussion_r1542657545
X-GitHub-Login: rsniezek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-desktop/package.nix b/pkgs/by-name/pr/protonmail-desktop/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  nativeBuildInputs = [ dpkg makeWrapper ];
> +
> +  unpackPhase = ''
> +    dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner
> +  '';

removed completely, the dpkg's built-in setup-hook works for me.
