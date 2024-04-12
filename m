From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: link native-messaging-hosts to correct location
Date: Fri, 12 Apr 2024 14:00:18 +0000
Message-ID: <303562.rc1562597580@nixpkgs.nixlore.dev>
In-Reply-To: <303562.patch.296632cf5ea1@nixpkgs.nixlore.dev>
References: <303562@nixpkgs.nixlore.dev> <303562.patch.296632cf5ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303562#discussion_r1562597580
X-GitHub-Login: jtojnar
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

Did not we do this before we had `MOZ_SYSTEM_DIR`? Why did it stop working? **Edit:** The env var was added in 8fab6c9520f3c4e304e9740ae4977ad6efe3425d precisely for native messaging hosts.
