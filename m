From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dart.file_picker: init
Date: Wed, 11 Dec 2024 13:15:59 +0000
Message-ID: <363407.rc1880179490@nixpkgs.nixlore.dev>
In-Reply-To: <363407.patch.9dc84e1150ed@nixpkgs.nixlore.dev>
References: <363407@nixpkgs.nixlore.dev> <363407.patch.9dc84e1150ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363407#discussion_r1880179490
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/file_picker/default.nix b/pkgs/development/compilers/dart/package-source-builders/file_picker/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "file_picker";
> +  inherit version src;
> +  inherit (src) passthru;
> +
> +  postPatch = ''
> +    substituteInPlace lib/src/linux/file_picker_linux.dart \
> +        --replace-fail "isExecutableOnPath('zenity')" "isExecutableOnPath('${zenity}/bin/zenity')"

Side note: this hack works because isExecutableOnPath uses `which`, and `which` returns the path itself if it's given a full path.
https://github.com/miguelpruivo/flutter_file_picker/blob/4dc10ccf3d703b92d62f0cc812e71989fd25d58e/lib/src/utils.dart#L57
