From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handheld-daemon: 3.6.1 -> 3.7.0
Date: Thu, 05 Dec 2024 12:06:52 +0000
Message-ID: <361364.rc1871265454@nixpkgs.nixlore.dev>
In-Reply-To: <361364.patch.2cf68f2bf376@nixpkgs.nixlore.dev>
References: <361364@nixpkgs.nixlore.dev> <361364.patch.2cf68f2bf376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361364#discussion_r1871265454
X-GitHub-Login: toast003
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

There's [quite a bit](https://github.com/search?q=repo%3Ahhd-dev%2Fhhd+path%3Aplugin.py+id&type=code) of variables that have `id` on their name so this breaks handheld-daemon.
```suggestion
        --replace-fail '"id"' '"${lib.getExe' toybox "id"}"'
```
This change would make it only change the path of `id`, which is what we want
