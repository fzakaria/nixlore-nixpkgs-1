From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20231221 -> 20240425
Date: Sat, 01 Jun 2024 13:54:53 +0000
Message-ID: <305817.rc1623226929@nixpkgs.nixlore.dev>
In-Reply-To: <305817.rc1586895784@nixpkgs.nixlore.dev>
References: <305817@nixpkgs.nixlore.dev> <305817.rc1586895784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305817#discussion_r1623226929
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/neomutt/default.nix b/pkgs/applications/networking/mailreaders/neomutt/default.nix
> @@ -73,42 +73,46 @@ stdenv.mkDerivation rec {
>    ''
>    # https://github.com/neomutt/neomutt-contrib
>    # Contains vim-keys, keybindings presets and more.
> -  + lib.optionalString withContrib "${lib.getExe lndir} ${passthru.contrib} $out/share/doc/neomutt";
> +  + lib.optionalString withContrib "${lib.getExe lndir} ${finalAttrs.passthru.contrib} $out/share/doc/neomutt";
>  
> -  doCheck = true;
> +  doCheck = false;

Took me a while to get to this, @nim65s, yet I believe I've found an acceptable approach and kindly re-request review.
