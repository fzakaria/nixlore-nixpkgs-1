From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Sun, 31 Dec 2023 11:04:14 +0000
Message-ID: <276997.rc1438865199@nixpkgs.nixlore.dev>
In-Reply-To: <276997.patch.4b1dcd356d0d@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev> <276997.patch.4b1dcd356d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#discussion_r1438865199
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  src = fetchzip {
> +    url = "https://downloads.maltego.com/maltego-v4/linux/Maltego.v${version}.linux.zip";
> +    hash = "sha256-q+1RYToZtBxAIDSiUWf3i/3GBBDwh6NWteHiK4VM1HY=";
> +  };
> +
> +  postPatch = ''
> +      substituteInPlace bin/maltego \
> +            --replace /usr/bin/awk ${gawk}/bin/awk

It's currently fine but you might want to know that there is a `lib.getExe` which essentially gives the same output by relying on `meta.mainProgram` or throwing a warning and guessing using the pname. Note that there is also a `lib.getExe'` where you provide the binary name as string. 
```suggestion
            --replace /usr/bin/awk ${lib.getExe gawk}
```
