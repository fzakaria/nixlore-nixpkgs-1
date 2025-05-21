From: "simonhollingshead" <simonhollingshead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ddddocr: init at 1.5.6
Date: Wed, 21 May 2025 23:43:03 +0000
Message-ID: <409264.rc2101361664@nixpkgs.nixlore.dev>
In-Reply-To: <409264.rc2100120460@nixpkgs.nixlore.dev>
References: <409264@nixpkgs.nixlore.dev> <409264.rc2100120460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409264#discussion_r2101361664
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ddddocr/default.nix b/pkgs/development/python-modules/ddddocr/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  dependencies = [
> +    numpy
> +    onnxruntime
> +    pillow
> +    opencv-python-headless
> +  ];
> +

In the restricted build environment, the import check works on x86 but not aarch64.  However, outside the restricted build environment importing works on all environments.  This poses a difficulty in making a valid import check - I suspect all I can do is solely run the test on x86-64 and just not test ARM.  See https://github.com/microsoft/onnxruntime/issues/10038.

pytestCheckHook cannot be used as the library has no tests.
