From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backintime: fix backintime-qt_polkit
Date: Tue, 14 Nov 2023 11:18:45 +0000
Message-ID: <267426.rc1392430608@nixpkgs.nixlore.dev>
In-Reply-To: <267426.patch.91fe6824ecf6@nixpkgs.nixlore.dev>
References: <267426@nixpkgs.nixlore.dev> <267426.patch.91fe6824ecf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267426#discussion_r1392430608
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/backintime/qt.nix b/pkgs/applications/networking/sync/backintime/qt.nix
> @@ -22,5 +22,27 @@ mkDerivation {
> [...]
> +    substituteInPlace "$out/share/polkit-1/actions/net.launchpad.backintime.policy" \
> +      --replace "/usr/bin/backintime-qt" "$out/bin/backintime-qt"
> +
> +    substituteInPlace "$out/share/applications/backintime-qt-root.desktop" \
> +      --replace "/usr/bin/backintime-qt" "backintime-qt"
> +
> +    substituteInPlace "$out/share/backintime/qt/serviceHelper.py" \
> +      --replace "'which'" "'${which}/bin/which'" \

Maybe replace occurrences like `${drv}/bin/name` with `${lib.getBin drv}/bin/name`?
