From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-session: 0-unstable-2024-01-17 -> 1.0.0-alpha.1
Date: Mon, 26 Aug 2024 11:02:09 +0000
Message-ID: <335417.rc1731077800@nixpkgs.nixlore.dev>
In-Reply-To: <335417.rc1729574921@nixpkgs.nixlore.dev>
References: <335417@nixpkgs.nixlore.dev> <335417.rc1729574921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335417#discussion_r1731077800
X-GitHub-Login: a-kenji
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

Thanks! I broke the line to be in line with the other lines.
That makes it easier to see.
