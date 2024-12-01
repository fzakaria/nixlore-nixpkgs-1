From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add boot.tmp.useZram option
Date: Sun, 01 Dec 2024 18:04:58 +0000
Message-ID: <320917.rc1864970879@nixpkgs.nixlore.dev>
In-Reply-To: <320917.patch.af93b70ddccc@nixpkgs.nixlore.dev>
References: <320917@nixpkgs.nixlore.dev> <320917.patch.af93b70ddccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320917#discussion_r1864970879
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/zram-as-tmp.nix b/nixos/modules/system/boot/zram-as-tmp.nix
> @@ -0,0 +1,96 @@
> [...]
> +let
> +  cfg = config.boot.tmp;
> +in
> +{
> +  options = {
> +    boot.tmp = with lib; {
> +      useZram = mkOption {
> +        type = types.bool;

```suggestion
    boot.tmp = {
      useZram = lib.mkOption {
        type = lib.types.bool;
```
Or inherit the relevant functions at the top of the file.
