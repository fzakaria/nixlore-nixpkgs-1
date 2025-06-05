From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/draupnir: init, nixosTests.draupnir: init
Date: Thu, 05 Jun 2025 16:14:28 +0000
Message-ID: <400194.rc2129214719@nixpkgs.nixlore.dev>
In-Reply-To: <400194.patch.4b153aad5d36@nixpkgs.nixlore.dev>
References: <400194@nixpkgs.nixlore.dev> <400194.patch.4b153aad5d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400194#discussion_r2129214719
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,210 @@
> [...]
> +        WorkingDirectory = "/var/lib/draupnir";
> +        StateDirectory = "draupnir";
> +        StateDirectoryMode = "0700";
> +        ProtectHome = true;
> +        PrivateDevices = true;
> +        Restart = "on-failure";
> +        RestartSec = "5s";
> +        DynamicUser = true;

I suggest deferring sandboxing to some future PR, if someone is interested in this.
I removed some options that are already implied by `DynamicUser=true`.
