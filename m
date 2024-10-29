From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] yuki-iptv: init at 0.0.15
Date: Tue, 29 Oct 2024 06:47:27 +0000
Message-ID: <351691.rc1820176990@nixpkgs.nixlore.dev>
In-Reply-To: <351691.patch.cabeb5a8c818@nixpkgs.nixlore.dev>
References: <351691@nixpkgs.nixlore.dev> <351691.patch.cabeb5a8c818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351691#discussion_r1820176990
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yuki-iptv/package.nix b/pkgs/by-name/yu/yuki-iptv/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "yuki-iptv";
> +  version = "0.0.15";
> +
> +  src = fetchurl {
> +    url = "https://codeberg.org/liya/yuki-iptv/archive/${version}.tar.gz";
> +    sha256 = "sha256-8u8KoabExVqyj8ohGUl28SqIJYGfNLNl/tyHM9gwX88=";
> +  };

```suggestion
  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = "liya";
    repo = "yuki-iptv";
    rev = "refs/tags/v${finalAttrs.version}";
    hash = "";
  };
```

refetch the hash.
