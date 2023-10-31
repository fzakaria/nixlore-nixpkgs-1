From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.libconfig: fix unstable store path dependency in test
Date: Tue, 31 Oct 2023 14:38:59 +0000
Message-ID: <264581.rc1377698457@nixpkgs.nixlore.dev>
In-Reply-To: <264581.rc1377694704@nixpkgs.nixlore.dev>
References: <264581@nixpkgs.nixlore.dev> <264581.rc1377694704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264581#discussion_r1377698457
X-GitHub-Login: ckiee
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

done, that does look better (:
