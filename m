From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melos: init at 6.2.0
Date: Thu, 07 Nov 2024 08:59:55 +0000
Message-ID: <334461.rc1832294145@nixpkgs.nixlore.dev>
In-Reply-To: <334461.patch.66f239ad8fba@nixpkgs.nixlore.dev>
References: <334461@nixpkgs.nixlore.dev> <334461.patch.66f239ad8fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334461#discussion_r1832294145
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/melos/package.nix b/pkgs/by-name/me/melos/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  preBuild = ''
> +    substituteInPlace lib/src/common/utils.dart --replace-fail "final melosPackageFileUri = await Isolate.resolvePackageUri(melosPackageUri);" "return \"$out\";"
> +    substituteInPlace lib/src/common/utils.dart --replace-fail "return p.normalize('\''${melosPackageFileUri!.toFilePath()}/../..');" " "
> +    mkdir -p $out
> +    cp -r templates $out/
> +  '';
> +
> +  meta = with lib; {

The `with lib;` could be easily removed.
