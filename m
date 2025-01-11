From: "ShadowApex" <ShadowApex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Sat, 11 Jan 2025 22:18:59 +0000
Message-ID: <368017.rc1912262488@nixpkgs.nixlore.dev>
In-Reply-To: <368017.rc1912022515@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.rc1912022515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1912262488
X-GitHub-Login: ShadowApex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengamepadui/package.nix b/pkgs/by-name/op/opengamepadui/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +
> +  meta = {
> +    description = "Open source gamepad-native game launcher and overlay";
> +    homepage = "https://github.com/ShadowBlip/OpenGamepadUI";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.linux;

Arm support should be possible, but adding support for it will require a bit of work to factor out all of the architecture assumptions. Ideally OpenGamepadUI should also be paired with Gamescope, which I'm not sure works very well on arm at the moment.

I will update this to be `x86_64-linux` only for now and hopefully can add arm support in the future.
