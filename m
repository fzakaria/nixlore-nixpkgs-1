From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Sun, 10 Mar 2024 11:28:55 +0000
Message-ID: <294622.rc1518826569@nixpkgs.nixlore.dev>
In-Reply-To: <294622.rc1518736158@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev> <294622.rc1518736158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#discussion_r1518826569
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/xephem/default.nix b/pkgs/applications/science/astronomy/xephem/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    mkdir -p $out/usr/share/man/man1
> +    cp xephem.1 $out/usr/share/man/man1/
> +
> +    mkdir $out/usr/share/icons
> +    cp XEphem.png $out/usr/share/icons/
> +  '';
> +
> +  desktopItems = [

Like this?
`nativeBuildInputs = [ copyDesktopItems ];`
