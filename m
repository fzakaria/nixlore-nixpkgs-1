From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] melodeon: init at 0.4.1
Date: Mon, 02 Sep 2024 16:14:10 +0000
Message-ID: <337782.rc1741107310@nixpkgs.nixlore.dev>
In-Reply-To: <337782.patch.3cee65f2f0fc@nixpkgs.nixlore.dev>
References: <337782@nixpkgs.nixlore.dev> <337782.patch.3cee65f2f0fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337782#discussion_r1741107310
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/melodeon/package.nix b/pkgs/by-name/me/melodeon/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    mainProgram = "melodeon";
> +    homepage = "https://github.com/CDrummond/melodeon";
> +    changelog = "https://github.com/CDrummond/melodeon/releases/tag/${finalAttrs.version}";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ edgar-vincent ];
> +  };
> +}

```suggestion
stdenv.mkDerivation (finalAttrs:{
  pname = "melodeon";
  version = "0.4.1";

  src = fetchFromGitHub {
    owner = "CDrummond";
    repo = "melodeon";
    rev = "refs/tags/${finalAttrs.version}";
    sha256 = "sha256-k74iJ3tmkMGUh4f538tjD7cv4ZXxm3x6M/d5HU25yPQ=";
    fetchSubmodules = true;
  };

  buildInputs = [
    qt6.qtbase
    qt6.qtwebengine
  ];

  nativeBuildInputs = [
    cmake
    gcc
    qt6.wrapQtAppsHook
  ];

  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];

  meta = with lib; {
    description = "QWebEngine wrapper for MaterialSkin on Lyrion Music Server (formerly Logitech Media Server)";
    mainProgram = "melodeon";
    homepage = "https://github.com/CDrummond/melodeon";
    changelog = "https://github.com/CDrummond/melodeon/releases/tag/${finalAttrs.version}";
    license = licenses.gpl3Plus;
    platforms = platforms.linux;
    maintainers = with maintainers; [ edgar-vincent ];
  };
})
```
