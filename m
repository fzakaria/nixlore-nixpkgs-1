From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Tue, 03 Sep 2024 16:31:26 +0000
Message-ID: <335751.rc1742358900@nixpkgs.nixlore.dev>
In-Reply-To: <335751.patch.83edf5a62649@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.patch.83edf5a62649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1742358900
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiwitalk/package.nix b/pkgs/by-name/ki/kiwitalk/package.nix
> @@ -62,14 +62,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  '';
> -
> -  preInstall = ''
> -    mv target/release/bundle/deb/*/data/usr/ $out
> +  postInstall = ''
>      # delete the generated desktop entry
> -    rm -r $out/share/applications
> +    rm $out/share/applications/kiwi-talk.desktop

In the cinny package, you replaced the desktopItems with a mutation of the provided desktop item; why the other approach here?
