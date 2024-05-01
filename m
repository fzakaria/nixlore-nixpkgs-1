From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plex: Harden plex service
Date: Wed, 01 May 2024 23:47:18 +0000
Message-ID: <293118.rc1586927836@nixpkgs.nixlore.dev>
In-Reply-To: <293118.patch.201a5ff61faa@nixpkgs.nixlore.dev>
References: <293118@nixpkgs.nixlore.dev> <293118.patch.201a5ff61faa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293118#discussion_r1586927836
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/plex.nix b/nixos/modules/services/misc/plex.nix
> @@ -93,6 +93,15 @@ in
> [...]
>        };
>  
> +      accelerationDevices = mkOption {
> +        type = types.listOf types.str;
> +        default = [];
> +        description = ''
> +          A list of device paths to hardware acceleration devices that Plex should
> +          have access to. This is useful for transcoding media files.

Escape hatches are important

```suggestion
          A list of device paths to hardware acceleration devices that Plex should
          have access to. This is useful when transcoding media files.
          The special value `"*"` will allow all devices.
```

This PR currently changes the default for existing setups, where no acceleration devices are used. At the very least it will require an entry into the release notes. Few read those however, and will then start complaining half year later about how plex "got worse over time".
I believe the default should be `[ "*" ]`, at the very least if the stateVersion is below 24.05.
