From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 0.21.0 -> 0.22.0
Date: Mon, 11 Mar 2024 19:54:05 +0000
Message-ID: <293938.rc1520352419@nixpkgs.nixlore.dev>
In-Reply-To: <293938.rc1519765850@nixpkgs.nixlore.dev>
References: <293938@nixpkgs.nixlore.dev> <293938.rc1519765850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293938#discussion_r1520352419
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sunshine/default.nix b/pkgs/servers/sunshine/default.nix
> @@ -39,29 +39,38 @@
> [...]
>    };
>  
> -  # fetch node_modules needed for webui
> +  patches = [
> +    # remove npm install as it needs internet access -- handled separately below
> +    ./dont-build-webui.patch
> +    # revert https://github.com/LizardByte/Sunshine/pull/2046 - let cmake install handle udev and systemd files
> +    ./systemd-udev-path.patch

@pbsds absolutely! I had completely missed that this was even a thing -- I have needed it so many times. updated. thanks!
