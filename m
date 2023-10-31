From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.libconfig: fix unstable store path dependency in test
Date: Tue, 31 Oct 2023 14:36:31 +0000
Message-ID: <264581.rc1377694704@nixpkgs.nixlore.dev>
In-Reply-To: <264581.patch.faf4e7b2dcf9@nixpkgs.nixlore.dev>
References: <264581@nixpkgs.nixlore.dev> <264581.patch.faf4e7b2dcf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264581#discussion_r1377694704
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/libconfig/test/comprehensive/default.nix b/pkgs/pkgs-lib/formats/libconfig/test/comprehensive/default.nix
> @@ -63,12 +63,16 @@ in
>  
>      doCheck = true;
>      checkPhase = ''
> -      diff -U3 ${./expected.txt} ${libconfig-test-cfg}
> +      cp ${./expected.txt} expected.txt
> +      substituteInPlace expected.txt \
> +          --replace "Placeholder to be replaced with the path of the libconfig-test-include file" \

The convention for replacements like these is usually `@whatever@` and then `--subst-var whatever`.
