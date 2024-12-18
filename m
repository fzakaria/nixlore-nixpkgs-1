From: "lennart-rth" <lennart-rth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foxglove-studio: init at 2.18.1
Date: Wed, 18 Dec 2024 01:26:33 +0000
Message-ID: <366007.rc1889466240@nixpkgs.nixlore.dev>
In-Reply-To: <366007.rc1889451519@nixpkgs.nixlore.dev>
References: <366007@nixpkgs.nixlore.dev> <366007.rc1889451519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366007#discussion_r1889466240
X-GitHub-Login: lennart-rth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +    mkdir -p $out/bin
> +    cp -R usr/share opt $out/
> +
> +    # Entrypoint
> +    mkdir -p $out/bin
> +    makeWrapper "$out/opt/Foxglove Studio/foxglove-studio" $out/bin/foxglove-studio \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath libraries}"

Mhm I got this from this very nice [blog](https://lantian.pub/en/article/modify-computer/nixos-packaging.lantian/#examples-closed-source-software--binary-distributed-ones) the `Medium: DingTalk (Auto Patch Binaries, Finding Dependencies)` example. 
I thought because I'm not sure if foxglove dynamically loads binaries I included it since it won't hurt. 
But if you are sure it doesn't i can remove it.
