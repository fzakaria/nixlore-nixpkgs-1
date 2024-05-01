From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20231221 -> 20240425
Date: Wed, 01 May 2024 22:42:41 +0000
Message-ID: <305817.rc1586895784@nixpkgs.nixlore.dev>
In-Reply-To: <305817.patch.bc72d82bbdc4@nixpkgs.nixlore.dev>
References: <305817@nixpkgs.nixlore.dev> <305817.patch.bc72d82bbdc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305817#discussion_r1586895784
X-GitHub-Login: nim65s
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

I don't think you intend to disable `doCheck` and fix `preCheck` in the same PR, do you ?
If this is what you really want, please document why you want to disable `doCheck`
