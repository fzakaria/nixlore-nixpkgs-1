From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libetebase: init at 0.5.6
Date: Tue, 09 Jan 2024 16:57:28 +0000
Message-ID: <261255.rc1446358311@nixpkgs.nixlore.dev>
In-Reply-To: <261255.patch.42cfdd97df6d@nixpkgs.nixlore.dev>
References: <261255@nixpkgs.nixlore.dev> <261255.patch.42cfdd97df6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261255#discussion_r1446358311
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libetebase/package.nix b/pkgs/by-name/li/libetebase/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ];
> +
> +  postInstall = ''
> +    install -d $out/lib/pkgconfig
> +    sed s#@prefix@#$out#g etebase.pc.in > $out/lib/pkgconfig/etebase.pc
> +    install -Dm644  EtebaseConfig.cmake -t $out/lib/cmake/Etebase

```suggestion
    install -Dm644 EtebaseConfig.cmake -t $out/lib/cmake/Etebase
```
