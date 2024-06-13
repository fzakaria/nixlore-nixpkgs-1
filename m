From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nautilus: Add NixOS module and pass extensions thru wrapper
Date: Thu, 13 Jun 2024 12:21:57 +0000
Message-ID: <319535.rc1638114491@nixpkgs.nixlore.dev>
In-Reply-To: <319535.rc1638052784@nixpkgs.nixlore.dev>
References: <319535@nixpkgs.nixlore.dev> <319535.rc1638052784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319535#discussion_r1638114491
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nautilus/wrapper.nix b/pkgs/by-name/na/nautilus/wrapper.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  paths = [ nautilus ] ++ nautilusExtensions;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postBuild = ''
> +    wrapProgram "$out/bin/nautilus" \
> +      --set "NAUTILUS_4_EXTENSION_DIR" "$out/lib/nautilusx-3"

Good catch

```suggestion
      --set "NAUTILUS_4_EXTENSION_DIR" "$out/lib/nautilus/extensions-4"
```
