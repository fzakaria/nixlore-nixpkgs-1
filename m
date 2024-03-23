From: "jonboh" <jonboh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfortivpn-webview-qt: init at 1.1.2
Date: Sat, 23 Mar 2024 19:02:09 +0000
Message-ID: <283560.rc1536678063@nixpkgs.nixlore.dev>
In-Reply-To: <283560.rc1472953615@nixpkgs.nixlore.dev>
References: <283560@nixpkgs.nixlore.dev> <283560.rc1472953615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283560#discussion_r1536678063
X-GitHub-Login: jonboh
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

I checked without the installPhase, but in that case there's no output in the result.
I've removed buildPhase, as it wasn't needed.
