From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backlight-control-rs: init at 1.0.0
Date: Tue, 03 Dec 2024 11:40:06 +0000
Message-ID: <360810.rc1867564830@nixpkgs.nixlore.dev>
In-Reply-To: <360810.patch.33e4f0f62134@nixpkgs.nixlore.dev>
References: <360810@nixpkgs.nixlore.dev> <360810.patch.33e4f0f62134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360810#discussion_r1867564830
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/backlight-control-rs.nix b/nixos/modules/programs/backlight-control-rs.nix
> @@ -0,0 +1,29 @@
> [...]
> +  options = {
> +    programs.backlight-control-rs = {
> +      enable = lib.mkOption {
> +        default = false;
> +        type = lib.types.bool;
> +        description = ''
> +          Whether to install backlight-control-rs and udev rules granting access to members of the "video" group.
> +        '';

```suggestion
      enable = lib.mkEnableOption ''
        backlight-control-rs, and add udev rules granting access to members of the "video" group.
      '';
```
