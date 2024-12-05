From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handheld-daemon: 3.6.1 -> 3.7.0
Date: Thu, 05 Dec 2024 14:01:04 +0000
Message-ID: <361364.rc1871439296@nixpkgs.nixlore.dev>
In-Reply-To: <361364.rc1871265454@nixpkgs.nixlore.dev>
References: <361364@nixpkgs.nixlore.dev> <361364.rc1871265454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361364#discussion_r1871439296
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -1,63 +1,96 @@
> [...]
> +        --replace-fail "dbus-monitor" "${lib.getExe' dbus "dbus-monitor"}" \
> +        --replace-fail "systemd-inhibit" "${lib.getExe' systemd "systemd-inhibit"}"
> +
> +      substituteInPlace src/hhd/plugins/overlay/x11.py \
> +        --replace-fail "lsof" "${lib.getExe lsof}"
> +
> +      substituteInPlace src/hhd/plugins/plugin.py \
> +        --replace-fail "id" "${lib.getExe' toybox "id"}"

Good catch, done.
