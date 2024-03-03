From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: add darwin support
Date: Sun, 03 Mar 2024 09:54:35 +0000
Message-ID: <292984.rc1510227351@nixpkgs.nixlore.dev>
In-Reply-To: <292984.patch.fcbd023d3cf5@nixpkgs.nixlore.dev>
References: <292984@nixpkgs.nixlore.dev> <292984.patch.fcbd023d3cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292984#discussion_r1510227351
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
> @@ -17,139 +17,172 @@
> [...]
> +    meta = with lib; metaCommon // {
> +      maintainers = teams.matrix.members;
> +      mainProgram = "element-desktop";
> +    };
> +  });
> +
> +  darwin = stdenv.mkDerivation (finalAttrs: builtins.removeAttrs pinData [ "hashes" ] // {
> +    pname = pname;

```suggestion
    inherit pname;
```
