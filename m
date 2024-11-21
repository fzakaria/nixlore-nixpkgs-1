From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pied: init at 0.3.0
Date: Thu, 21 Nov 2024 21:24:38 +0000
Message-ID: <357976.rc1852927128@nixpkgs.nixlore.dev>
In-Reply-To: <357976.patch.f14c946931a6@nixpkgs.nixlore.dev>
References: <357976@nixpkgs.nixlore.dev> <357976.patch.f14c946931a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357976#discussion_r1852927128
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  postInstall = ''
> +    install -D flatpak/com.mikeasoft.pied.desktop -t $out/share/applications
> +    install -D flatpak/com.mikeasoft.pied.png -t $out/share/pixmaps
> +  '';
> +
> +  meta = {
> +    description = "Pied makes it simple to install and manage text-to-speech Piper voices for use with Speech Dispatcher.";

`meta.description` should not have an ending `.`
Also, it should ideally not have the package name itself in it.
See: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

The `.desktop` file has "Text-to-speech voice manager" as the comment.
Combining that together with the current description should give a shorter and more information dense description:

e.g.
"Piper text-to-speech voice manager for use with Speech Dispatcher"
or
"Piper text-to-speech voice manager for Speech Dispatcher"
