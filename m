From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "dbus: Switch default implementation to broker"
Date: Mon, 29 Apr 2024 11:55:21 +0000
Message-ID: <307731.rc1582971824@nixpkgs.nixlore.dev>
In-Reply-To: <307731.rc1582932698@nixpkgs.nixlore.dev>
References: <307731@nixpkgs.nixlore.dev> <307731.rc1582932698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307731#discussion_r1582971824
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -39,12 +39,14 @@ in
> [...]
> +        default = "dbus";
>          description = ''
>            The implementation to use for the message bus defined by the D-Bus specification.
>            Can be either the classic dbus daemon or dbus-broker, which aims to provide high
>            performance and reliability, while keeping compatibility to the D-Bus
>            reference implementation.
> +          dbus-broker currently has some issues on NixOS, which is why it's
> +          considered experimental and not the default for now.

I can also entirely drop this line (it wasn't part of the revert per se). We can create a tracking issue to re-enable it past the next branchoff.
