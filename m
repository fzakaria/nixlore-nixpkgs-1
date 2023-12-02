From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bngblaster: init at 0.8.28
Date: Sat, 02 Dec 2023 16:47:33 +0000
Message-ID: <268174.rc1412837616@nixpkgs.nixlore.dev>
In-Reply-To: <268174.patch.7e4d7bb5d7a7@nixpkgs.nixlore.dev>
References: <268174@nixpkgs.nixlore.dev> <268174.patch.7e4d7bb5d7a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268174#discussion_r1412837616
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bn/bngblaster/package.nix b/pkgs/by-name/bn/bngblaster/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    "-DBNGBLASTER_VERSION=${finalAttrs.version}"
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/rtbrick/bngblaster/";
> +    changelog = "https://github.com/rtbrick/bngblaster/releases/tag/${version}";

doesn't this need to be:
```suggestion
    changelog = "https://github.com/rtbrick/bngblaster/releases/tag/${finalAttrs.version}";
```
