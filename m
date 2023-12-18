From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacedrive: add darwin
Date: Mon, 18 Dec 2023 20:28:47 +0000
Message-ID: <275049.rc1430615248@nixpkgs.nixlore.dev>
In-Reply-To: <275049.patch.29cf4af1d58e@nixpkgs.nixlore.dev>
References: <275049@nixpkgs.nixlore.dev> <275049.patch.29cf4af1d58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275049#discussion_r1430615248
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacedrive/package.nix b/pkgs/by-name/sp/spacedrive/package.nix
> @@ -1,39 +1,77 @@
> [...]
> +  }.${stdenv.system} or (throw "${pname}-${version}: ${stdenv.system} is unsupported.");
> +
> +  meta = {
> +    description = "An open source file manager, powered by a virtual distributed filesystem";
> +    homepage = "https://www.spacedrive.com";
> +    changelog = "https://github.com/spacedriveapp/spacedrive/releases/tag/${version}";
> +    platforms = [ "aarch64-darwin" "x86_64-darwin" "x86_64-linux" ];
> +    license = with lib.licenses; [ agpl3Plus ];

This should still follow the recommended way of declaring a single license.

```suggestion
    license = lib.licenses.agpl3Plus;
```
