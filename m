From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: Add accelerationDevices config option for hardware acceleration
Date: Tue, 28 Jan 2025 02:13:53 +0000
Message-ID: <376339.rc1931429208@nixpkgs.nixlore.dev>
In-Reply-To: <376339.rc1931288684@nixpkgs.nixlore.dev>
References: <376339@nixpkgs.nixlore.dev> <376339.rc1931288684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376339#discussion_r1931429208
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -161,6 +164,17 @@ in
> [...]
> +    accelerationDevices = mkOption {
> +      type = types.listOf types.str;
> +      default = [ "*" ];
> +      example = [ "/dev/dri/renderD128" ];
> +      description = ''
> +        A list of device paths to hardware acceleration devices that immich should
> +        have access to. This is useful when transcoding media files.
> +        The special value `"*"` will allow all devices.

> In this case `[ ]` would mean access to all devices.

Is that how systemd handles it? That's kinda weird. And kinda confusing. Maybe put this explicitly in the docs too. That `[ ]` would allow access to all devices.
