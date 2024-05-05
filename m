From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] primecount, primesieve: refactor
Date: Sun, 05 May 2024 16:47:55 +0000
Message-ID: <294869.rc1590355167@nixpkgs.nixlore.dev>
In-Reply-To: <294869.patch.8bc529842155@nixpkgs.nixlore.dev>
References: <294869@nixpkgs.nixlore.dev> <294869.patch.8bc529842155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294869#discussion_r1590355167
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/primesieve/package.nix b/pkgs/by-name/pr/primesieve/package.nix
> @@ -1,25 +1,35 @@
> [...]
>      owner = "kimwalisch";
>      repo = "primesieve";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";
>      hash = "sha256-AHl2GfZ1oJ8ZyjJzvg10AqN7TA7HFZ+qa6N2v51Qa78=";
>    };
>  
> +  outputs = [ "out" "dev" "lib" "man" ];

I guess this breaks openturns: https://hydra.nixos.org/job/nixpkgs/trunk/openturns.x86_64-linux

@AndersonTorres Could you have a look?
