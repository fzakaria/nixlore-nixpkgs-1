From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sof-firmware: clean up package; provide update script
Date: Thu, 24 Apr 2025 12:55:16 +0000
Message-ID: <401442.rc2058363803@nixpkgs.nixlore.dev>
In-Reply-To: <401442.patch.54e960363a5b@nixpkgs.nixlore.dev>
References: <401442@nixpkgs.nixlore.dev> <401442.patch.54e960363a5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401442#discussion_r2058363803
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sof-firmware/package.nix b/pkgs/by-name/so/sof-firmware/package.nix
> @@ -2,45 +2,46 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "sof-firmware";
>    version = "2025.01.1";
>  
>    src = fetchurl {
> -    url = "https://github.com/thesofproject/sof-bin/releases/download/v${version}/sof-bin-${version}.tar.gz";
> +    url = "https://github.com/thesofproject/sof-bin/releases/download/v${finalAttrs.version}/sof-bin-${finalAttrs.version}.tar.gz";
>      sha256 = "sha256-o2IQ2cJF6BsNlnTWsn0f1BIpaM+SWu/FW0htNlD4gyM=";

```suggestion
    hash = "sha256-o2IQ2cJF6BsNlnTWsn0f1BIpaM+SWu/FW0htNlD4gyM=";
```
While you're at it :)
