From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] widevine-cdm: add aarch64 support
Date: Thu, 29 Aug 2024 20:43:12 +0000
Message-ID: <337261.rc1737157093@nixpkgs.nixlore.dev>
In-Reply-To: <337261.rc1737141138@nixpkgs.nixlore.dev>
References: <337261@nixpkgs.nixlore.dev> <337261.rc1737141138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337261#discussion_r1737157093
X-GitHub-Login: winterqt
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

curl in this case is a glorified copy or symlink. It makes sense to use it upstream because they're downloading from a URL. Please try `cp` or `ln`ing the file to see if that works, it should.
