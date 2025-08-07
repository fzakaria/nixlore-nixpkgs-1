From: "louis-thevenet" <louis-thevenet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: 0.11.9 -> 0.13.2
Date: Thu, 07 Aug 2025 17:30:48 +0000
Message-ID: <423662.rc2260989213@nixpkgs.nixlore.dev>
In-Reply-To: <423662.patch.b9b371c2e1f6@nixpkgs.nixlore.dev>
References: <423662@nixpkgs.nixlore.dev> <423662.patch.b9b371c2e1f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423662#discussion_r2260989213
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -2,22 +2,33 @@
> [...]
> -  cargoHash = "sha256-n417hrDLpBD7LhtHfqHPgr9N+gkdC9nw+iDnNRcTqQQ=";
> +  cargoHash = "sha256-LfaYRrJ4ZXoNVDsI650t+A7mWB9+2+znATp+mqDwTiE=";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/tv \
> +      --prefix PATH : ${lib.makeBinPath [ fd ]}

```suggestion
      --prefix PATH : ${lib.makeBinPath extraPackages}
```
