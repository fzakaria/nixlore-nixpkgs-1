From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lact: init module
Date: Mon, 03 Mar 2025 00:03:57 +0000
Message-ID: <338059.rc1976754183@nixpkgs.nixlore.dev>
In-Reply-To: <338059.patch.2685904c8825@nixpkgs.nixlore.dev>
References: <338059@nixpkgs.nixlore.dev> <338059.patch.2685904c8825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338059#discussion_r1976754183
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/lact.nix b/nixos/modules/services/hardware/lact.nix
> @@ -0,0 +1,112 @@
> [...]
> +      environment.etc."lact/config.yaml".source = configFile;
> +
> +      # Copied from https://github.com/ilya-zlobintsev/LACT/blob/master/res/lactd.service
> +      systemd.services.lactd = {
> +        wantedBy = [ "multi-user.target" ];
> +        unitConfig = {
> +          Description = "AMDGPU Control Daemon";
> +          After = [ "multi-user.target" ];

Use the after one level above
