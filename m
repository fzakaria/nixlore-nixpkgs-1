From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passmark-performancetest: init at 11.0.1002
Date: Sun, 03 Dec 2023 06:51:21 +0000
Message-ID: <261158.rc1413013470@nixpkgs.nixlore.dev>
In-Reply-To: <261158.rc1412840652@nixpkgs.nixlore.dev>
References: <261158@nixpkgs.nixlore.dev> <261158.rc1412840652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261158#discussion_r1413013470
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/passmark-performancetest/default.nix b/pkgs/tools/misc/passmark-performancetest/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    };
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  inherit version;
> +  pname = "passmark-performancetest";
> +
> +  src = fetchurl (sources.${stdenv.system});

I use the same style as Geekbench --- is there an suggested way to fix this issue? I saw eval will only take place based on `meta.platform` 

https://github.com/NixOS/nixpkgs/blob/187c4aed7c7d6922464c2bdd5ddaf5c82b36bc7b/pkgs/tools/misc/geekbench/6.nix#L30
