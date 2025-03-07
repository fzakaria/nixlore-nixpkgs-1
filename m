From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen: init at 6.2.2501
Date: Fri, 07 Mar 2025 04:36:27 +0000
Message-ID: <387788.rc1984434746@nixpkgs.nixlore.dev>
In-Reply-To: <387788.rc1984398814@nixpkgs.nixlore.dev>
References: <387788@nixpkgs.nixlore.dev> <387788.rc1984398814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387788#discussion_r1984434746
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netgen/package.nix b/pkgs/by-name/ne/netgen/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +    wrapProgram "$out/bin/netgen" --set NETGENDIR "$out/bin"
> +  '';
> +
> +  preInstallCheck = ''
> +    export PYTHONPATH=$out/${python3Packages.python.sitePackages}:$PYTHONPATH
> +  '';
> +
> +  installCheckTarget = "test";

tests including some pytest code which should be in installCheckPhase
