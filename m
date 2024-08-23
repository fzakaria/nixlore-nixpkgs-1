From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-session: 0-unstable-2024-01-17 -> 1.0.0-alpha.1
Date: Fri, 23 Aug 2024 22:34:09 +0000
Message-ID: <335417.rc1729574921@nixpkgs.nixlore.dev>
In-Reply-To: <335417.patch.54da000d8730@nixpkgs.nixlore.dev>
References: <335417@nixpkgs.nixlore.dev> <335417.patch.54da000d8730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335417#discussion_r1729574921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-session/package.nix b/pkgs/by-name/co/cosmic-session/package.nix
> @@ -11,38 +11,33 @@
> [...]
> -        --replace '/usr/bin/cosmic-session' "$out/bin/cosmic-session" \
> -        --replace '/usr/bin/dbus-run-session' "${
> -          lib.getBin dbus
> -        }/bin/dbus-run-session"
> -    substituteInPlace data/cosmic.desktop --replace '/usr/bin/start-cosmic' "$out/bin/start-cosmic"
> +      --replace-fail '/usr/bin/cosmic-session' "${placeholder "out"}/bin/cosmic-session" \
> +      --replace-fail '/usr/bin/dbus-run-session' "${lib.getBin dbus}/bin/dbus-run-session"
> +    substituteInPlace data/cosmic.desktop --replace '/usr/bin/start-cosmic' "${placeholder "out"}/bin/start-cosmic"

```suggestion
    substituteInPlace data/cosmic.desktop --replace-fail '/usr/bin/start-cosmic' "${placeholder "out"}/bin/start-cosmic"
```
