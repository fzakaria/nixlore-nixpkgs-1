From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: fix openvpn; refactor install and fixup
Date: Sat, 29 Mar 2025 04:32:16 +0000
Message-ID: <394130.rc2019701426@nixpkgs.nixlore.dev>
In-Reply-To: <394130@nixpkgs.nixlore.dev>
References: <394130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394130#discussion_r2019701426
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh b/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
> @@ -81,6 +81,9 @@ if [[ -z "${__nix_wrapQtAppsHook-}" ]]; then
>              [ -d "$targetDir" ] || continue
>  
>              find "$targetDir" ! -type d -executable -print0 | while IFS= read -r -d '' file; do
> +                # Skip the file if it is not a binary (ELF or Mach-O)
> +                isELF "$file" || isMachO "$file" || continue

This alone justifies going to staging. Also, why?
