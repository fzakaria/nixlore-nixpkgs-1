From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgfutils: init at 0.25-unstable-2017-11-27
Date: Thu, 30 Nov 2023 17:15:20 +0000
Message-ID: <271166.rc1410993057@nixpkgs.nixlore.dev>
In-Reply-To: <271166.patch.def748adb46d@nixpkgs.nixlore.dev>
References: <271166@nixpkgs.nixlore.dev> <271166.patch.def748adb46d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271166#discussion_r1410993057
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sgfutils/package.nix b/pkgs/by-name/sg/sgfutils/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  postFixup = ''
> +    wrapProgram $out/bin/sgftopng \
> +      --prefix PATH : ${lib.makeBinPath [ imagemagick ]} \
> +      --set-default FONTCONFIG_FILE ${makeFontsConf { fontDirectories = []; }}
> +  '';
> +  meta = with lib; {
> +    homepage = "https://homepages.cwi.nl/~aeb/go/sgfutils/html/sgfutils.html";
> +    description = "A fast and high-quality audio music similarity library written in C/C++";

Is this now a music similarity library or tools to deal with go games?
