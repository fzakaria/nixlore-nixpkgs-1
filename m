From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-broker: avoid errors when reloading when /tmp got remounted
Date: Thu, 14 Dec 2023 17:31:42 +0000
Message-ID: <274035.rc1427028373@nixpkgs.nixlore.dev>
In-Reply-To: <274035.patch.a57f41e5d7ff@nixpkgs.nixlore.dev>
References: <274035@nixpkgs.nixlore.dev> <274035.patch.a57f41e5d7ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274035#discussion_r1427028373
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -184,6 +184,11 @@ in
>          aliases = [
>            "dbus.service"
>          ];
> +        unitConfig = {
> +          # We get errors when reloading the dbus-broker service
> +          # if /tmp got remounted after this service started
> +          RequiresMountsFor = [ "/tmp" ];

Could you give an example of those errors in this PR? Is this the total set of mounts required?
