From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kshutdown: init at 5.91-beta
Date: Tue, 26 Mar 2024 10:50:03 +0000
Message-ID: <298729.rc1538997685@nixpkgs.nixlore.dev>
In-Reply-To: <298729.patch.fe78a1b27bb5@nixpkgs.nixlore.dev>
References: <298729@nixpkgs.nixlore.dev> <298729.patch.fe78a1b27bb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298729#discussion_r1538997685
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/kshutdown/package.nix b/pkgs/by-name/ks/kshutdown/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://sf.net/projects/kshutdown/files/KShutdown/5.91-beta/kshutdown-source${version}.zip/download";
> +    sha256 = "sha256-gWXpVBhoZ57kaQV1C+xCBYc2gZjzJfFViD/SI9D+BRc=";
> +    name = "kshutdown-source-5.91-beta.zip";
> +  };
> +
> +  nativeBuildInputs = with libsForQt5; [ extra-cmake-modules unzip kxmlgui knotifyconfig kidletime wrapQtAppsHook ];

all the `kXXXXX` dependencies are not `nativeBuildInputs`.
