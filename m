From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrefine: init at 3.7.7
Date: Sat, 03 Feb 2024 12:57:31 +0000
Message-ID: <265959.rc1477061958@nixpkgs.nixlore.dev>
In-Reply-To: <265959.patch.272f7bb1f4d0@nixpkgs.nixlore.dev>
References: <265959@nixpkgs.nixlore.dev> <265959.patch.272f7bb1f4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265959#discussion_r1477061958
X-GitHub-Login: das-g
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

Could we get the OpenRefine tests to run (in the test phase, if possible)? (Or is this about the test of the dependencies rather than of OpenRefine itself?)
