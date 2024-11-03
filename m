From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] light: fetch source from gitlab
Date: Sun, 03 Nov 2024 09:08:45 +0000
Message-ID: <344563.rc1826926264@nixpkgs.nixlore.dev>
In-Reply-To: <344563.patch.7edefa553108@nixpkgs.nixlore.dev>
References: <344563@nixpkgs.nixlore.dev> <344563.patch.7edefa553108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344563#discussion_r1826926264
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/light/package.nix b/pkgs/by-name/li/light/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    ./0001-define-light-loglevel-as-extern.patch
> +  ];
> +
> +  # ensure udev rules can find the commands used
> +  postPatch = ''
> +    substituteInPlace 90-backlight.rules \
> +      --replace-fail '/bin/chgrp' '${coreutils}/bin/chgrp' \
> +      --replace-fail '/bin/chmod' '${coreutils}/bin/chmod'

nit: change to `lib.getExe'` to be more forward compatible
