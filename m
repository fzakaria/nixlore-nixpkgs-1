From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: fixup ZoomWebviewHost cannot launch
Date: Thu, 22 Aug 2024 15:47:32 +0000
Message-ID: <327271.rc1727399417@nixpkgs.nixlore.dev>
In-Reply-To: <327271.patch.46877fd93276@nixpkgs.nixlore.dev>
References: <327271@nixpkgs.nixlore.dev> <327271.patch.46877fd93276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327271#discussion_r1727399417
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -168,6 +168,10 @@ stdenv.mkDerivation rec {
>      makeWrapper $out/opt/zoom/.zoom $out/opt/zoom/zoom \
>        --prefix LD_LIBRARY_PATH ":" ${libs}
>  
> +    mv $out/opt/zoom/ZoomWebviewHost $out/opt/zoom/.ZoomWebviewHost
> +    makeWrapper $out/opt/zoom/.ZoomWebviewHost $out/opt/zoom/ZoomWebviewHost \
> +      --prefix LD_LIBRARY_PATH ":" ${libs}

```suggestion
      --prefix LD_LIBRARY_PATH ":" "${libs}:$out/opt/zoom/cef:$out/opt/zoom/Qt/lib"
```
