From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] station: 1.52.2 -> 2.5.0
Date: Sat, 04 Nov 2023 03:12:37 +0000
Message-ID: <265341.rc1382324843@nixpkgs.nixlore.dev>
In-Reply-To: <265341.patch.b0f259639ced@nixpkgs.nixlore.dev>
References: <265341@nixpkgs.nixlore.dev> <265341.patch.b0f259639ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265341#discussion_r1382324843
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/station/default.nix b/pkgs/applications/networking/station/default.nix
> @@ -1,13 +1,13 @@
> [...]
> +  arch = "x86_64";
>    name = "${pname}-${version}";
>  
>    src = fetchurl {
> -    url = "https://github.com/getstation/desktop-app-releases/releases/download/${version}/Station-${version}-x86_64.AppImage";
> -    sha256 = "0lhiwvnf94is9klvzrqv2wri53gj8nms9lg2678bs4y58pvjxwid";
> +    url = "https://github.com/getstation/desktop-app-releases/releases/download/${version}/Station-${arch}.AppImage";
> +    sha256 = "72fdb91171712078596faada28135d2ead6cad63780596085d0f5c1b32ee4c1c";

```suggestion
    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
```
Could you please use SRI hash instead?
https://nixos.org/manual/nixpkgs/stable/#fetchurl
