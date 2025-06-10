From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzmenu: init at 0.2.1
Date: Tue, 10 Jun 2025 07:01:07 +0000
Message-ID: <415411.rc2137073556@nixpkgs.nixlore.dev>
In-Reply-To: <415411.patch.56aee41960cb@nixpkgs.nixlore.dev>
References: <415411@nixpkgs.nixlore.dev> <415411.patch.56aee41960cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415411#discussion_r2137073556
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bz/bzmenu/package.nix b/pkgs/by-name/bz/bzmenu/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  cargoHash = "sha256-DvnWw4yH4ghFb368cms981pENez0zTgvpMghDTrah50=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    bluez

bluez is not linked against bzmenu. bzmenu talks with bluetoothd by dbus.

try `nix path-info -hS --recursive ./result`. There's no bluez.
