From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: link native-messaging-hosts to correct location
Date: Mon, 20 May 2024 00:23:49 +0000
Message-ID: <303562.rc1606134447@nixpkgs.nixlore.dev>
In-Reply-To: <303562.rc1562597580@nixpkgs.nixlore.dev>
References: <303562@nixpkgs.nixlore.dev> <303562.rc1562597580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303562#discussion_r1606134447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -324,6 +324,8 @@ let
>              --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
>              --suffix XDG_DATA_DIRS : '${gnome.adwaita-icon-theme}/share' \
>              --set-default MOZ_ENABLE_WAYLAND 1 \
> +            ${lib.optionalString (nativeMessagingHosts != []) "--run \"mkdir -p ~/.mozilla/native-messaging-hosts\""} \
> +            ${lib.concatMapStringsSep " " (ext: "--run \"ln -sfLt ~/.mozilla/native-messaging-hosts ${ext}/lib/mozilla/native-messaging-hosts/*\"") nativeMessagingHosts} \

Yeah, I've added a new argument weather our patch is included and based on that I choose the where to link the extensions to.
