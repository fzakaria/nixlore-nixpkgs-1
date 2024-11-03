From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: make webkitgtk dependency optional
Date: Sun, 03 Nov 2024 19:37:42 +0000
Message-ID: <353243.rc1827051737@nixpkgs.nixlore.dev>
In-Reply-To: <353243.rc1827024447@nixpkgs.nixlore.dev>
References: <353243@nixpkgs.nixlore.dev> <353243.rc1827024447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353243#discussion_r1827051737
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/with-webkit.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/with-webkit.nix
> @@ -0,0 +1,43 @@
> [...]
> +    installPhase = ''
> +      mkdir -p $out
> +      cp -r ${telegram-desktop}/share $out
> +      substituteInPlace $out/share/dbus-1/services/* --replace-fail ${telegram-desktop} $out
> +    '';
> +    postFixup = ''
> +      mkdir -p $out/bin
> +      makeBinaryWrapper {${telegram-desktop},$out}/bin/${telegram-desktop.meta.mainProgram} \

Hmm... That would mean each override has to provide two packages (unwrapped and wrapped)? And those sitting in by-name will get -unwrapped in their folder names?
