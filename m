From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dronecan-gui-tool: init at 1.2.28-unstable-2025-06-17
Date: Fri, 21 Feb 2025 22:28:05 +0000
Message-ID: <310975.rc1966278476@nixpkgs.nixlore.dev>
In-Reply-To: <310975.patch.4f463ac163fc@nixpkgs.nixlore.dev>
References: <310975@nixpkgs.nixlore.dev> <310975.patch.4f463ac163fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310975#discussion_r1966278476
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtwidgets/default.nix b/pkgs/development/python-modules/qtwidgets/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  patches = [
> +    ./fix-qtgui-import.patch
> +    ./fix-missing-svgs.patch
> +  ];
> +
> +  build-inputs = [ setuptools-scm ];

```suggestion
  # Remove install_requires on markdown. It is not used.
  postPatch = ''
    substituteInPlace setup.py --replace-fail "'markdown'," ""
  '';

  build-system = [ setuptools-scm ];
```
Or amend the second patch
