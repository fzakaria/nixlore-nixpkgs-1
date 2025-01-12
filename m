From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: define and handle encryptionPassword option
Date: Sun, 12 Jan 2025 22:20:11 +0000
Message-ID: <342138.rc1912550964@nixpkgs.nixlore.dev>
In-Reply-To: <342138.patch.137b008b5e5b@nixpkgs.nixlore.dev>
References: <342138@nixpkgs.nixlore.dev> <342138.patch.137b008b5e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342138#discussion_r1912550964
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -941,10 +941,11 @@ in {
> [...]
> -  syncthing-no-settings = handleTest ./syncthing-no-settings.nix {};
> -  syncthing-init = handleTest ./syncthing-init.nix {};
> -  syncthing-many-devices = handleTest ./syncthing-many-devices.nix {};
> +  syncthing = handleTest ./syncthing/default.nix {};
> +  syncthing-no-settings = handleTest ./syncthing/no-settings.nix {};
> +  syncthing-init = handleTest ./syncthing/init.nix {};
> +  syncthing-many-devices = handleTest ./syncthing/many-devices.nix {};
> +  syncthing-folders = handleTest ./syncthing/folders.nix {};

These renames are a nice refactor to do, but they're also conflict prone (I think it's the reason this PR is currently conflicting). Suggestion: do this in a separate, simpler PR that can get merged quickly.
