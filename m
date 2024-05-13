From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Mon, 13 May 2024 02:33:39 +0000
Message-ID: <310701.rc1597804474@nixpkgs.nixlore.dev>
In-Reply-To: <310701.patch.9982056b38f1@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.patch.9982056b38f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1597804474
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotify/package.nix b/pkgs/by-name/zo/zotify/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  patchPhase = ''
> +    substituteInPlace ./setup.cfg --replace-fail "protobuf==3.20.1" "protobuf"
> +  '';
> +
> +  pyproject = true;
> +
> +  nativeBuildInputs = [ python3Packages.setuptools ];

This should be `build-systems`, there have been some relatively recent changes surrounding the python wrapper 

Read around here
https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-parameters
