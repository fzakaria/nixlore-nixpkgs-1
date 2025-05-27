From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nekoray: fix TUN functionality
Date: Tue, 27 May 2025 02:12:18 +0000
Message-ID: <410840.rc2108018828@nixpkgs.nixlore.dev>
In-Reply-To: <410840.patch.49a60b722eb4@nixpkgs.nixlore.dev>
References: <410840@nixpkgs.nixlore.dev> <410840.patch.49a60b722eb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410840#discussion_r2108018828
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nekoray.nix b/nixos/modules/programs/nekoray.nix
> @@ -0,0 +1,75 @@
> [...]
> +            ];
> +
> +            const expectedCmd = "${config.security.wrappers.nekobox_core.source}";
> +
> +            if (allowedActionIds.indexOf(action.id) !== -1) {
> +              try {
> +                var parentPid = polkit.spawn(["${lib.getExe' pkgs.procps "ps"}", "-o", "ppid=", subject.pid]).trim();
> +                var parentCmd = polkit.spawn(["${lib.getExe' pkgs.procps "ps"}", "-o", "command=", parentPid]).trim();

This is insecure 🙃
