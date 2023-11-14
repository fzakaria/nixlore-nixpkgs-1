From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backintime: fix backintime-qt_polkit
Date: Tue, 14 Nov 2023 12:28:23 +0000
Message-ID: <267426.rc1392515326@nixpkgs.nixlore.dev>
In-Reply-To: <267426.rc1392429034@nixpkgs.nixlore.dev>
References: <267426@nixpkgs.nixlore.dev> <267426.rc1392429034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267426#discussion_r1392515326
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/backintime/qt.nix b/pkgs/applications/networking/sync/backintime/qt.nix
> @@ -22,5 +22,27 @@ mkDerivation {
> [...]
> +
> +    substituteInPlace "$out/share/dbus-1/system-services/net.launchpad.backintime.serviceHelper.service" \
> +      --replace "/usr/bin/python3" "${python'}/bin/python3" \
> +      --replace "/usr/share/backintime" "$out/share/backintime"
> +
> +    substituteInPlace "$out/bin/backintime-qt_polkit" \
> +      --replace "/usr/bin/backintime-qt" "$out/bin/backintime-qt"
> +    wrapProgram "$out/bin/backintime-qt_polkit" \

fixed
