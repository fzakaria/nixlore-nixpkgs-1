From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] raycast: fix passthru.updateScript
Date: Tue, 16 Apr 2024 04:14:37 +0000
Message-ID: <304076.rc1566682992@nixpkgs.nixlore.dev>
In-Reply-To: <304076.patch.bc0d9e1cef6c@nixpkgs.nixlore.dev>
References: <304076@nixpkgs.nixlore.dev> <304076.patch.bc0d9e1cef6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304076#discussion_r1566682992
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/raycast/default.nix b/pkgs/os-specific/darwin/raycast/default.nix
> @@ -36,25 +36,23 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -    };
> -  };
> +  passthru.updateScript = lib.getExe (writeShellApplication {
> +    name = "raycast-update-script";
> +    runtimeInputs = [ curl jq common-updater-scripts ];
> +    text = ''
> +      set -eo pipefail
> +      url=$(curl --silent "https://releases.raycast.com/releases/latest?build=universal")

Double quote these $( assignments
