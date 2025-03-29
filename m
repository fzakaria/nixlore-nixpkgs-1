From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: fix openvpn; refactor install and fixup
Date: Sat, 29 Mar 2025 07:57:13 +0000
Message-ID: <394130.rc2019748235@nixpkgs.nixlore.dev>
In-Reply-To: <394130.rc2019701426@nixpkgs.nixlore.dev>
References: <394130@nixpkgs.nixlore.dev> <394130.rc2019701426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394130#discussion_r2019748235
X-GitHub-Login: sund3RRR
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

[Documentation](https://github.com/NixOS/nixpkgs/blob/dc52ceb7eb870dd0c852cb9a4c5e96d313a1e296/doc/languages-frameworks/qt.section.md#locating-additional-runtime-dependencies-qt-runtime-dependencies) says that 
>wrapQtAppsHook ignores files that are non-ELF executables. This means that scripts won't be automatically wrapped so you'll need to manually wrap them as previously mentioned. An example of when you'd always need to do this is with Python applications that use PyQt

But it is wrong for qt6, only qt5 has [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh#L88) fix. So, I just cherry-picked that. I have a counter question: **Why has this been the case so far**?
