From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Mon, 05 Aug 2024 14:12:45 +0000
Message-ID: <310474.rc1704187421@nixpkgs.nixlore.dev>
In-Reply-To: <310474.patch.0295652d91b3@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev> <310474.patch.0295652d91b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#discussion_r1704187421
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +    "--bind /var/lib/todesk /opt/todesk/config" # create the folder before bind to avoid permission denided.
> +    "--bind ${todesk-unwrapped}/bin /opt/todesk/bin"
> +    "--bind /home /home"
> +    "--bind /var/lib/todesk /etc/todesk" # service write uuid here. Such a pain!
> +  ]; # soft link doesn't work so that we should bind ourselves
> +  runScript = writeShellScript "ToDesk.sh" ''
> +    export LIBVA_DRIVER_NAME=iHD
> +    export LIBVA_DRIVERS_PATH=${todesk-unwrapped}/bin

is this correct? Isn't the `lib`directory home to the drivers?
