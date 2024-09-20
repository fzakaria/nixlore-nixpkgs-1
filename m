From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add support for building fully dm-verity protected images with systemd-repart
Date: Fri, 20 Sep 2024 14:56:10 +0000
Message-ID: <343252.rc1768771796@nixpkgs.nixlore.dev>
In-Reply-To: <343252.rc1768768657@nixpkgs.nixlore.dev>
References: <343252@nixpkgs.nixlore.dev> <343252.rc1768768657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343252#discussion_r1768771796
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-verity-store.nix b/nixos/modules/image/repart-verity-store.nix
> @@ -0,0 +1,209 @@
> [...]
> +in
> +{
> +  options.image.repart.verityStore = {
> +    enable = lib.mkEnableOption "enable building images with a dm-verity protected store";
> +
> +    ukiPath = lib.mkOption {
> +      type = lib.types.str;
> +      default = "/EFI/Linux/${config.system.boot.loader.ukiFile}";

More specifically, if you have something like:

```nix
"/EFI/Linux/${config.system.boot.loader.ukiFile}".source =
${config.system.build.uki}/${config.system.boot.loader.ukiFile}";
```

in the contents of your ESP.

I think the UKI is gonna loop.
