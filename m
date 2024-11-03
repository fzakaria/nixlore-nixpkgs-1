From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] light: fetch source from gitlab
Date: Sun, 03 Nov 2024 07:00:51 +0000
Message-ID: <344563.rc1826917071@nixpkgs.nixlore.dev>
In-Reply-To: <344563.patch.7edefa553108@nixpkgs.nixlore.dev>
References: <344563@nixpkgs.nixlore.dev> <344563.patch.7edefa553108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344563#discussion_r1826917071
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/light/package.nix b/pkgs/by-name/li/light/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  patches = [
> +    ./0001-fix-build.patch
> +  ];
> +
> +  # ensure udev rules can find the commands used
> +  postPatch = ''
> +    substituteInPlace 90-backlight.rules \
> +      --replace '/bin/chgrp' '${coreutils}/bin/chgrp' \

Consider using --replace-fail, replace is deprecated
