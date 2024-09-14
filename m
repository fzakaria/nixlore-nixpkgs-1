From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox-static: init
Date: Sat, 14 Sep 2024 10:16:34 +0000
Message-ID: <341780.rc1759711207@nixpkgs.nixlore.dev>
In-Reply-To: <341780.patch.e1fe3dc1d39a@nixpkgs.nixlore.dev>
References: <341780@nixpkgs.nixlore.dev> <341780.patch.e1fe3dc1d39a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341780#discussion_r1759711207
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gns3/server.nix b/pkgs/applications/networking/gns3/server.nix
> @@ -27,7 +27,7 @@ python3Packages.buildPythonApplication {
>  
>    # GNS3 2.3.26 requires a static BusyBox for the Docker integration
>    prePatch = ''
> -    cp ${pkgsStatic.busybox}/bin/busybox gns3server/compute/docker/resources/bin/busybox
> +    cp ${busybox-static}/bin/busybox gns3server/compute/docker/resources/bin/busybox

I confirmed that removing the whole `prePatch` makes the build for gns3-server fail, but using `busybox-static` keeps it working, so this change should be good!
