From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfortivpn-webview-qt: init at 1.1.2
Date: Wed, 31 Jan 2024 14:59:51 +0000
Message-ID: <283560.rc1472953615@nixpkgs.nixlore.dev>
In-Reply-To: <283560.patch.14dfe7b5335a@nixpkgs.nixlore.dev>
References: <283560@nixpkgs.nixlore.dev> <283560.patch.14dfe7b5335a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283560#discussion_r1472953615
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfortivpn-webview-qt/package.nix b/pkgs/by-name/op/openfortivpn-webview-qt/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  buildPhase = ''
> +    qmake .
> +    make
> +  '';
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp openfortivpn-webview $out/bin/
> +  '';

specifying build phases as such should not be necessary, these can likely be removed
