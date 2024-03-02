From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tabby: bump 0.7.0 -> 0.8.3 and add systemd service
Date: Sat, 02 Mar 2024 21:50:55 +0000
Message-ID: <292873.rc1510082072@nixpkgs.nixlore.dev>
In-Reply-To: <292873.patch.d9188fc882a4@nixpkgs.nixlore.dev>
References: <292873@nixpkgs.nixlore.dev> <292873.patch.d9188fc882a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292873#discussion_r1510082072
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tabby.nix b/nixos/modules/services/misc/tabby.nix
> @@ -0,0 +1,183 @@
> [...]
> +
> +    systemd = let
> +      serviceUser = {
> +        WorkingDirectory = "/var/lib/tabby";
> +        StateDirectory = [ "tabby" ];
> +        ConfigurationDirectory = [ "tabby" ];
> +        DynamicUser = true;
> +        User = "tabby";

Could you just add a comment above that we are adding a username and a group to enable adding models manually by running a command as tabby user.
