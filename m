From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wfview: init at 2.10, {libsForQt5,kdePackages}.qcustomplot: init at 2.1.1
Date: Mon, 12 May 2025 14:28:03 +0000
Message-ID: <404699.rc2084816882@nixpkgs.nixlore.dev>
In-Reply-To: <404699.patch.9d500f45ea13@nixpkgs.nixlore.dev>
References: <404699@nixpkgs.nixlore.dev> <404699.patch.9d500f45ea13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404699#discussion_r2084816882
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wf/wfview/package.nix b/pkgs/by-name/wf/wfview/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    ]
> +    ++ (with qt6; [
> +      qtbase
> +      qtserialport
> +      qtmultimedia
> +      qtwebsockets
> +    ])
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [

```suggestion
      qt6Packages.qcustomplot
      qt6.qtbase
      qt6.qtserialport
      qt6.qtmultimedia
      qt6.qtwebsockets
    ]
    ++ lib.optionals stdenv.hostPlatform.isLinux [
```

It's a bit excessive to add `with` here, also the parentheses wrapping `buildInputs` are unnecessary.
