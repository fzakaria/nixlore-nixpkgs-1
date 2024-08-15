From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 0.8.7-beta; nixos/ersatztv init module
Date: Thu, 15 Aug 2024 16:04:48 +0000
Message-ID: <330706.rc1718622627@nixpkgs.nixlore.dev>
In-Reply-To: <330706.rc1694354950@nixpkgs.nixlore.dev>
References: <330706@nixpkgs.nixlore.dev> <330706.rc1694354950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330706#discussion_r1718622627
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/ersatztv/package.nix b/pkgs/by-name/er/ersatztv/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ErsatzTV";
> +    repo = "ErsatzTV";
> +    rev = "v${version}";
> +    sha256 = "sha256-G3yw9aYZABEyghCddpAoO71wrjVbWiVJALEMZSbr2Lg=";
> +  };
> +
> +  propagatedBuildInputs = [ sqlite ];

_Disclaimer: I am probably wrong as I'm still confused by propagation too and how to use it_

Propagating the build input means that if other packages depend on this `ersatztv` one, they will be built as if they included `sqlite` in their build inputs. This is needed in several package ecosystem where dependencies need to be available at runtime.
