From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "dbus: Switch default implementation to broker"
Date: Mon, 29 Apr 2024 11:43:38 +0000
Message-ID: <307731.rc1582932698@nixpkgs.nixlore.dev>
In-Reply-To: <307731.patch.b0d99c50c033@nixpkgs.nixlore.dev>
References: <307731@nixpkgs.nixlore.dev> <307731.patch.b0d99c50c033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307731#discussion_r1582932698
X-GitHub-Login: SuperSandro2000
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

What issues exactly? This vague comment isn't helpful for the reader.

I've been running this since months without any issues on all my systems, so it cannot be that experimental.
