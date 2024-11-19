From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chatterino7: init at 7.5.1
Date: Tue, 19 Nov 2024 07:25:10 +0000
Message-ID: <345298.rc1847770115@nixpkgs.nixlore.dev>
In-Reply-To: <345298.patch.27086b1617e7@nixpkgs.nixlore.dev>
References: <345298@nixpkgs.nixlore.dev> <345298.patch.27086b1617e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345298#discussion_r1847770115
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
> @@ -1,49 +1,130 @@
> [...]
> +        qt6.qt5compat
> +        boost
> +        openssl
> +        libsecret
> +      ] ++ lib.optionals stdenv.hostPlatform.isLinux [ qt6.qtwayland ];
> +
> +      GIT_HASH = "nix-${version}";
> +      cmakeFlags = [ "-DBUILD_WITH_QT6=ON" ];

```suggestion
      cmakeFlags = [ (lib.cmakeBool "BUILD_WITH_QT6" true) ];
```
