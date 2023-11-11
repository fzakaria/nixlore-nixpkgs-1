From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Sat, 11 Nov 2023 11:23:20 +0000
Message-ID: <266099.rc1390204891@nixpkgs.nixlore.dev>
In-Reply-To: <266099.rc1385292911@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev> <266099.rc1385292911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#discussion_r1390204891
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mujoco/default.nix b/pkgs/applications/science/robotics/mujoco/default.nix
> @@ -1,122 +1,230 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "deepmind";
> -    repo = pname;
> -    rev = version;
> -    hash = "sha256-LgpA+iPGqciHuWBSD6/7yvZ7p+vo48ZYKjjrDZSnAwE=";
> +      nativeBuildInputs = [ cmake ];
> +      buildInputs = [ glm spdlog cereal_1_3_2 pin.tmd ];

sdflib does not build with `cereal 1.3.0` because a `cereal::cereal` link target cannot be found. 1.3.2 is also the version that is pinned upstream.
