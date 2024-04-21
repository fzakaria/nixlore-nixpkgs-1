From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] filebrowser: 2.23.0 -> 2.28.0, add service module
Date: Sun, 21 Apr 2024 01:47:40 +0000
Message-ID: <289750.rc1573486173@nixpkgs.nixlore.dev>
In-Reply-To: <289750.patch.eb40383d2637@nixpkgs.nixlore.dev>
References: <289750@nixpkgs.nixlore.dev> <289750.patch.eb40383d2637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289750#discussion_r1573486173
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filebrowser.nix b/nixos/modules/services/web-apps/filebrowser.nix
> @@ -0,0 +1,179 @@
> [...]
> +        MemoryDenyWriteExecute = "yes";
> +        LockPersonality = "yes";
> +
> +        ExecStartPre = ''
> +          ${pkgs.coreutils}/bin/mkdir -p ${toString cfg.rootDir}
> +        '';
> +
> +        ExecStart = "${pkgs.filebrowser}/bin/filebrowser --config ${configFile}";

Parameterize the package, using `cfg.package`.
