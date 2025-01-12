From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: define and handle encryptionPassword option
Date: Sun, 12 Jan 2025 20:01:20 +0000
Message-ID: <342138.rc1912526405@nixpkgs.nixlore.dev>
In-Reply-To: <342138.patch.0bc8c16f7da3@nixpkgs.nixlore.dev>
References: <342138@nixpkgs.nixlore.dev> <342138.patch.0bc8c16f7da3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342138#discussion_r1912526405
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -34,12 +34,22 @@ let
> [...]
> +      folderDevices = folder.devices;
> +    in
> +      if builtins.isList folderDevices then
> +        map (device:
> +          if builtins.isString device then
> +            { deviceId = cfg.settings.devices.${device}.id; }
> +          else
> +            device

I don't understand how we'd ever end up here. With the code in this PR, if `devices` is a list, then isn't it guaranteed to be a list of `str`s? (I am proposing changing that below)
