From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nekoray: fix TUN functionality
Date: Tue, 27 May 2025 09:15:45 +0000
Message-ID: <410840.rc2108675269@nixpkgs.nixlore.dev>
In-Reply-To: <410840.patch.49a60b722eb4@nixpkgs.nixlore.dev>
References: <410840@nixpkgs.nixlore.dev> <410840.patch.49a60b722eb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410840#discussion_r2108675269
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nekoray.nix b/nixos/modules/programs/nekoray.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +            if (allowedActionIds.indexOf(action.id) !== -1) {
> +              try {
> +                var parentPid = polkit.spawn(["${lib.getExe' pkgs.procps "ps"}", "-o", "ppid=", subject.pid]).trim();
> +                var parentCap = polkit.spawn(["${lib.getExe' pkgs.libcap "getpcaps"}", parentPid]).trim();
> +                if (parentCap.includes("cap_net_admin") && parentCap.includes("cap_net_raw")) {
> +                  return polkit.Result.YES;
> +                } else {

So if I understand this correctly, anything that has both of these caps will be allowed to use the actions specified above.

I don't really know how capabilities work, so I'll trust that this is fine, as written in your comment above.
