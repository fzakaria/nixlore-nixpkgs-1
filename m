From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sun, 09 Nov 2025 05:39:04 +0000
Message-ID: <423945.rc2507617089@nixpkgs.nixlore.dev>
In-Reply-To: <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2507617089
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/package.nix b/pkgs/by-name/re/regina-normal/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    qt6.qtsvg
> +    shared-mime-info
> +  ];
> +
> +  prePatch = ''
> +    substituteInPlace python/regina/CMakeLists.txt \
> +      --replace-fail '$ENV{DESTDIR}''${Python_SITELIB}' \
> +      "${placeholder "out"}/${python3.sitePackages}"

```suggestion
      --replace-fail '$ENV{DESTDIR}''${Python_SITELIB}' "${placeholder "out"}/${python3.sitePackages}"
```
