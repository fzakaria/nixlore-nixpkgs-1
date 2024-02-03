From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrefine: init at 3.7.7
Date: Sat, 03 Feb 2024 13:30:17 +0000
Message-ID: <265959.rc1477065612@nixpkgs.nixlore.dev>
In-Reply-To: <265959.rc1477061958@nixpkgs.nixlore.dev>
References: <265959@nixpkgs.nixlore.dev> <265959.rc1477061958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265959#discussion_r1477065612
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openrefine/default.nix b/pkgs/applications/science/misc/openrefine/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +  inherit src version;
> +
> +  pname = "openrefine";
> +
> +  postPatch = ''
> +    cp -r ${npmPkg} main/webapp/modules/core/3rdparty
> +  '';
> +  mvnParameters = "-DskipTests=true -pl !packaging";

From memory this is just one of those things where the build Does Weird Things without it set. Getting it building at all was at the edge of my abilities TBH.
