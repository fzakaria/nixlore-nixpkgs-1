From: "dxwil" <dxwil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] widevine-cdm: add aarch64 support
Date: Thu, 29 Aug 2024 20:37:51 +0000
Message-ID: <337261.rc1737148750@nixpkgs.nixlore.dev>
In-Reply-To: <337261.rc1737141138@nixpkgs.nixlore.dev>
References: <337261@nixpkgs.nixlore.dev> <337261.rc1737141138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337261#discussion_r1737148750
X-GitHub-Login: dxwil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/misc/widevine-cdm.nix b/pkgs/applications/networking/browsers/misc/widevine-cdm.nix
> @@ -1,34 +1,70 @@
> [...]
>      hash = "sha256-lGTrSzUk5FluH1o4E/9atLIabEpco3C3gZw+y6H6LJo=";
>      stripRoot = false;
>    };
>  
> +  buildInputs = [ squashfsTools curl python3 ];
> +
> +  unpackPhase = if stdenv.isAarch64 then ''
> +    curl -# -o lacros.squashfs "file://$src"

Could you elaborate, I don't think I understand? unsquashfs wouldn't work without renaming using curl like widevine-installer does, but I only tried a few times, maybe it makes sense to figure this part out and remove curl from the buildInputs if that's what you mean.
