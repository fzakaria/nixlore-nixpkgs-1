From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainbowcrack: init at 1.8
Date: Sat, 17 Feb 2024 09:09:05 +0000
Message-ID: <288895.rc1493281842@nixpkgs.nixlore.dev>
In-Reply-To: <288895.rc1491331579@nixpkgs.nixlore.dev>
References: <288895@nixpkgs.nixlore.dev> <288895.rc1491331579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288895#discussion_r1493281842
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainbowcrack/package.nix b/pkgs/by-name/ra/rainbowcrack/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  installPhase = ''
> +    runHook preinstall
> +    mkdir -p $out/{bin,usr/share/rainbowcrack}
> +    cp -R *.txt rt* rcrack $out/usr/share/rainbowcrack
> +    cp -R debian/helper-script/* $out/bin
> +    chmod 755 $out/usr/share/rainbowcrack/rcrack
> +    find $out{bin,/usr/share/rainbowcrack} -name "r*" -exec chmod 755 {} \;
> +    sed -i 's/\/usr/result\/usr/g' $out/bin/*

Im not quite sure how to implement wrapProgram --chdir here, but i've been able to make other changes as requested.
