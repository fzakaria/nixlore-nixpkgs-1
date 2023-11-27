From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wfview: init at latest
Date: Mon, 27 Nov 2023 15:04:13 +0000
Message-ID: <269686.rc1406298265@nixpkgs.nixlore.dev>
In-Reply-To: <269686.patch.4aa075d68c9a@nixpkgs.nixlore.dev>
References: <269686@nixpkgs.nixlore.dev> <269686.patch.4aa075d68c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269686#discussion_r1406298265
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qcustomplot/default.nix b/pkgs/applications/graphics/qcustomplot/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "2.1.1";
> +  src = fetchurl {
> +    url = "https://www.qcustomplot.com/release/2.1.1/QCustomPlot-source.tar.gz";
> +    sha256 = "sha256:Xi0i3sd5248B81fL2yXlT7z5ca2u516ujXrSRESHGC8=";
> +  };
> +  patches = [ ./add-cmake.patch ];
> +  cmakeFlags = [ "-DUSE_QT_VERSION=5" ];
> +  nativeBuildInputs = [ gcc cmake pkg-config ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
```
