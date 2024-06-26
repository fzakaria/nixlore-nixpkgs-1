From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Wed, 26 Jun 2024 14:11:58 +0000
Message-ID: <277531.rc1654952065@nixpkgs.nixlore.dev>
In-Reply-To: <277531.patch.727bfcd1e1ff@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.patch.727bfcd1e1ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1654952065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portals/termfilechooser.nix b/nixos/modules/config/xdg/portals/termfilechooser.nix
> @@ -0,0 +1,88 @@
> [...]
> +    };
> +
> +    systemd.user.services.xdg-desktop-portal-termfilechooser = {
> +      overrideStrategy = "asDropinIfExists";
> +
> +      # override default exec start
> +      serviceConfig.ExecStart = [
> +        # Empty ExecStart value to override the field

```suggestion
      serviceConfig.ExecStart = [
```
that is standard systemd behavior and should be well known for contributors
