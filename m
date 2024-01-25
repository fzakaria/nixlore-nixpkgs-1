From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsc: init at 1.3
Date: Thu, 25 Jan 2024 13:43:22 +0000
Message-ID: <283431.rc1466398966@nixpkgs.nixlore.dev>
In-Reply-To: <283431.patch.a64183fc085d@nixpkgs.nixlore.dev>
References: <283431@nixpkgs.nixlore.dev> <283431.patch.a64183fc085d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283431#discussion_r1466398966
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gsc/package.nix b/pkgs/by-name/gs/gsc/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "sha256-U5lP8tpk8Vfsg2GMC80Az/oHdmqHApYZFX01clT/moo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  preConfigure = "substituteInPlace gsc.c --replace '/usr/share/GSC' '${placeholder "out"}/share/GSC'";

Could you use a multi-line string for this?
