From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poptracker: init at 0.25.7
Date: Tue, 16 Jan 2024 21:41:04 +0000
Message-ID: <280039.rc1454077959@nixpkgs.nixlore.dev>
In-Reply-To: <280039.rc1452951603@nixpkgs.nixlore.dev>
References: <280039@nixpkgs.nixlore.dev> <280039.rc1452951603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280039#discussion_r1454077959
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poptracker/package.nix b/pkgs/by-name/po/poptracker/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir $out
> +    cp build/linux-x86_64/poptracker $out
> +    cp -r assets $out/assets

ok, i asked on the [matrix channel](https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$R4KY1kbT3KRwghwIF5RR53bkH4QegeY1HEI0edxcpl8?via=nixos.org&via=matrix.org&via=nixos.dev) and a work-around would be to do something like:
https://github.com/NixOS/nixpkgs/blob/c3e128f3c0ecc1fb04aef9f72b3dcc2f6cecf370/pkgs/applications/window-managers/gamescope/default.nix#L60-L64

so patches becomes just `patches = [ ./the.diff ];` and then in postPatch the replace happens.

and rather than installing in `$out/` it seems, from a casual inspection of /usr/share, better to install into `$out/share/$pname/`.
