From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add pipewire config
Date: Sat, 16 Dec 2023 11:54:16 +0000
Message-ID: <272534.rc1428787561@nixpkgs.nixlore.dev>
In-Reply-To: <272534.patch.8ba76f8dd460@nixpkgs.nixlore.dev>
References: <272534@nixpkgs.nixlore.dev> <272534.patch.8ba76f8dd460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272534#discussion_r1428787561
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -72,15 +73,103 @@ in {
> [...]
> +      };
>      };
>    };
>  
>    imports = [
> -    (lib.mkRemovedOptionModule ["services" "pipewire" "config"] ''
> -      Overriding default Pipewire configuration through NixOS options never worked correctly and is no longer supported.
> -      Please create drop-in files in /etc/pipewire/pipewire.conf.d/ to make the desired setting changes instead.

Maybe we should rename the new option to something like `extraConfig`, and then update this assert to point people to it?
