From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: fix com.google.Chrome.desktop
Date: Sat, 17 May 2025 17:10:04 +0000
Message-ID: <407964.rc2094169371@nixpkgs.nixlore.dev>
In-Reply-To: <407964.rc2094151426@nixpkgs.nixlore.dev>
References: <407964@nixpkgs.nixlore.dev> <407964.rc2094151426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407964#discussion_r2094169371
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
> @@ -225,6 +225,8 @@ let
>  
>        substituteInPlace $out/share/google/$appname/google-$appname \
>          --replace-fail 'CHROME_WRAPPER' 'WRAPPER'
> +      substituteInPlace $out/share/applications/com.google.Chrome.desktop \
> +        --replace-fail /usr/bin/google-chrome-$dist $exe
>        substituteInPlace $out/share/applications/google-$appname.desktop \
>          --replace-fail /usr/bin/google-chrome-$dist $exe

I'm afraid that there are many references to google-chrome.desktop: https://github.com/search?q=language%3ANix+google-chrome.desktop&type=code
So it may be breaking.
