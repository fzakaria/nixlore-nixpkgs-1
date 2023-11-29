From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simdutf: init at 4.0.5
Date: Wed, 29 Nov 2023 05:32:22 +0000
Message-ID: <270395.rc1408763977@nixpkgs.nixlore.dev>
In-Reply-To: <270395.patch.791984bf189c@nixpkgs.nixlore.dev>
References: <270395@nixpkgs.nixlore.dev> <270395.patch.791984bf189c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270395#discussion_r1408763977
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simdutf/package.nix b/pkgs/by-name/si/simdutf/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "simdutf";
> +    repo = "simdutf";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-HNTVo/uB7UTCy5VVdmf6vka9T+htra7Vk7NF4hByGP4=";
> +  };
> +

```suggestion
  postPatch = ''
    substituteInPlace tools/CMakeLists.txt --replace "-Wl,--gc-sections" ""
  '';
```
