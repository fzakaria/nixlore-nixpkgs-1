From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apple-fonts: init at 1.0.3
Date: Sun, 07 Jan 2024 15:31:20 +0000
Message-ID: <279387.rc1444026248@nixpkgs.nixlore.dev>
In-Reply-To: <279387@nixpkgs.nixlore.dev>
References: <279387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279387#discussion_r1444026248
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/apple-fonts/default.nix b/pkgs/data/fonts/apple-fonts/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    url = "https://devimages-cdn.apple.com/design/resources/download/SF-Mono.dmg";
> +    sha256 = "sha256-pqkYgJZttKKHqTYobBUjud0fW79dS5tdzYJ23we9TW4=";
> +  };
> +
> +  ny = fetchurl {
> +    url = "https://devimages-cdn.apple.com/design/resources/download/NY.dmg";
> +    sha256 = "sha256-XOiWc4c7Yah+mM7axk8g1gY12vXamQF78Keqd3/0/cE=";
> +  };

```suggestion
let
  pro = fetchurl {
    url = "https://devimages-cdn.apple.com/design/resources/download/SF-Pro.dmg";
    hash = "sha256-nkuHge3/Vy8lwYx9z+pvsQZfzrNIP4K0OutpPl4yXn0=";
  };

  compact = fetchurl {
    url = "https://devimages-cdn.apple.com/design/resources/download/SF-Compact.dmg";
    hash = "sha256-+Q4HInJBl3FLb29/x9utf7A55uh5r79eh/7hdQDdbSI=";
  };

  mono = fetchurl {
    url = "https://devimages-cdn.apple.com/design/resources/download/SF-Mono.dmg";
    hash = "sha256-pqkYgJZttKKHqTYobBUjud0fW79dS5tdzYJ23we9TW4=";
  };

  ny = fetchurl {
    url = "https://devimages-cdn.apple.com/design/resources/download/NY.dmg";
    hash = "sha256-XOiWc4c7Yah+mM7axk8g1gY12vXamQF78Keqd3/0/cE=";
  };
in
stdenv.mkDerivation rec {
  pname = "apple-fonts";
  version = "1.0.3";
```
