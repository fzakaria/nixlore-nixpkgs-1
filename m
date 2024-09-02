From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passhole: init at 1.10.0
Date: Mon, 02 Sep 2024 13:44:45 +0000
Message-ID: <338373.rc1740949022@nixpkgs.nixlore.dev>
In-Reply-To: <338373.patch.739b5e739615@nixpkgs.nixlore.dev>
References: <338373@nixpkgs.nixlore.dev> <338373.patch.739b5e739615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338373#discussion_r1740949022
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passhole/package.nix b/pkgs/by-name/pa/passhole/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +stdenv.mkDerivation {
> +  inherit pname version;
> +
> +  src = passhole;
> +  installPhase = ''
> +    mkdir $out
> +    cp -rv ${passhole}/bin $out
> +  '';

I'm not sure why two deravation here. You can leave python3.pkgs.buildPythonPackage here simply.


Do the same thing as https://github.com/NixOS/nixpkgs/blob/afefcacba65525aac7f9d1009c9666f76aac227f/pkgs/applications/misc/meerk40t/camera.nix.

Remove let...in and use rec. `finalAttrs` is the best choice but if it doesn't work, use `rec` instead.
