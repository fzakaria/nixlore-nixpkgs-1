From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Bump jetbrains 2024.2
Date: Sat, 17 Aug 2024 12:31:55 +0000
Message-ID: <334777.rc1720770175@nixpkgs.nixlore.dev>
In-Reply-To: <334777.patch.5ed7d4c9a3fe@nixpkgs.nixlore.dev>
References: <334777@nixpkgs.nixlore.dev> <334777.patch.5ed7d4c9a3fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334777#discussion_r1720770175
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/bin/linux.nix b/pkgs/applications/editors/jetbrains/bin/linux.nix
> @@ -116,7 +116,7 @@ with stdenv; lib.makeOverridable mkDerivation (rec {
>        --set-default LOCALE_ARCHIVE "${glibcLocales}/lib/locale/locale-archive" \
>        --set-default ${hiName}_VM_OPTIONS ${vmoptsFile}
>  
> -    ln -s "$out/$pname/bin/${loName}.sh" $out/bin/$pname
> +    ln -s "$out/$pname/bin/${loName}" $out/bin/$pname

This breaks for IDEs that have not yet hit 2024.2, such as RustRover. It also does not wrap the launcher correctly, as the old `.sh` file is wrapped instead just above.

My PR into your branch fixes this as well.
