From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/monado: add forceDefaultRuntime option
Date: Tue, 19 Nov 2024 17:37:33 +0000
Message-ID: <348815.rc1848789464@nixpkgs.nixlore.dev>
In-Reply-To: <348815.patch.91fee431005a@nixpkgs.nixlore.dev>
References: <348815@nixpkgs.nixlore.dev> <348815.patch.91fee431005a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348815#discussion_r1848789464
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
> @@ -68,6 +82,16 @@ in
> [...]
> +        preStart = mkIf cfg.forceDefaultRuntime ''
> +          XDG_CONFIG_HOME="''${XDG_CONFIG_HOME:-$HOME/.config}"
> +          targetDir="$XDG_CONFIG_HOME/openxr/1"
> +          activeRuntimePath="$targetDir/active_runtime.json"
> +
> +          echo "Note: Replacing active runtime at '$activeRuntimePath'"
> +          mkdir -p "$targetDir"
> +          cp -f ${runtimeManifest} "$activeRuntimePath"

Would a symlink make more sense?
