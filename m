From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj-data: init at 1.16.0
Date: Thu, 18 Jan 2024 21:41:02 +0000
Message-ID: <280062.rc1458005949@nixpkgs.nixlore.dev>
In-Reply-To: <280062.rc1449446969@nixpkgs.nixlore.dev>
References: <280062@nixpkgs.nixlore.dev> <280062.rc1449446969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280062#discussion_r1458005949
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proj-data/tests.nix b/pkgs/by-name/pr/proj-data/tests.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +let
> +  inherit (proj-data) pname;
> +in
> +runCommand "${pname}-tests" { meta.timeout = 60; }
> +  ''
> +    # add proj-data files to proj resources search path
> +    export PROJ_DATA=${proj}/share/proj:${proj-data}

> I am not sure what is the best approach. We can wrap all executables with `PROJ_DATA` path, […]

Sounds good.

> but it wouldn't help with dozens of other apps using `proj` as library (like QGIS for example).

Isn't that unrelated? We'd be making one thing work without breaking anything else, right?
