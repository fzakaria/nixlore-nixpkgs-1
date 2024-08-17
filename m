From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melos: init at 6.2.0
Date: Sat, 17 Aug 2024 08:23:59 +0000
Message-ID: <334461.rc1720739168@nixpkgs.nixlore.dev>
In-Reply-To: <334461.patch.66f239ad8fba@nixpkgs.nixlore.dev>
References: <334461@nixpkgs.nixlore.dev> <334461.patch.66f239ad8fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334461#discussion_r1720739168
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/melos/package.nix b/pkgs/by-name/me/melos/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  patches = [ ./add-generic-main.patch ];
> +
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +
> +  # hard code the path to the melos templates
> +  preBuild = ''
> +    substituteInPlace lib/src/common/utils.dart --replace-fail final\ melosPackageFileUri\ =\ await\ Isolate.resolvePackageUri\(melosPackageUri\)\; return\ \"$out\"\;
> +    substituteInPlace lib/src/common/utils.dart --replace-fail return\ p.normalize\(\'\$\{melosPackageFileUri!.toFilePath\(\)}/../..\'\)\; " "

Can you please wrap with double quotes the string and separate them correctly. Reading this is very complicated, it's hard to distinguish what is going to be replaced.
