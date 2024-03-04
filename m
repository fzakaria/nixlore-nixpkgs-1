From: "ghthor" <ghthor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tabby: bump 0.7.0 -> 0.8.3 and add systemd service
Date: Mon, 04 Mar 2024 03:13:16 +0000
Message-ID: <292873.rc1510545603@nixpkgs.nixlore.dev>
In-Reply-To: <292873.rc1510082212@nixpkgs.nixlore.dev>
References: <292873@nixpkgs.nixlore.dev> <292873.rc1510082212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292873#discussion_r1510545603
X-GitHub-Login: ghthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tabby.nix b/nixos/modules/services/misc/tabby.nix
> @@ -0,0 +1,183 @@
> [...]
> +        DynamicUser = true;
> +        User = "tabby";
> +        Group = "tabby";
> +      };
> +
> +      serviceEnv = lib.mkMerge [
> +        {
> +          TABBY_ROOT = "%S/tabby";

![Screenshot_2024-03-03_22-03-48](https://github.com/NixOS/nixpkgs/assets/160298/ac9072af-16bb-478c-a6db-91403e5ff78a)

https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html

I think `%S` just resolves to `/var/lib`.

Used this as reference https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/ollama.nix#L48

And confirmed that `TABBY_ROOT=/var/lib/tabby` after systemd fills in `%S` with the following command

```
❯ sudo cat /proc/$(systemctl show --property MainPID tabby | cut -d= -f2)/environ | xargs --null --max-args=1 echo | grep ^TABBY
TABBY_DISABLE_USAGE_COLLECTION=1
TABBY_ROOT=/var/lib/tabby
```
