From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] direwolf: refactor; direwolf-unstable: init at 1.7-unstable-2025-04-29
Date: Mon, 12 May 2025 21:01:20 +0000
Message-ID: <406106.rc2085488584@nixpkgs.nixlore.dev>
In-Reply-To: <406106.rc2085104104@nixpkgs.nixlore.dev>
References: <406106@nixpkgs.nixlore.dev> <406106.rc2085104104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406106#discussion_r2085488584
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/direwolf-unstable/package.nix b/pkgs/by-name/di/direwolf-unstable/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +        [
> +          "deviceid.c"
> +          "tocalls.yaml"
> +          "--replace-fail /usr/lib/udev/rules.d/ ${placeholder "out"}/lib/udev/rules.d/ --replace-fail /etc/udev/rules.d/"
> +        ]
> +        oldAttrs.postPatch;
> +
> +    dontVersionCheck = true;

`direwolf-unstable` uses version `<latest stable>-unstable-<date>`, i.e. `1.7-...` as per the contribution guidelines you mentioned, but it says it's a development version of `1.8`. Therefore the check fails.
