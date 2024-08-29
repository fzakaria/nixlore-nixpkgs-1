From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimme-aws-creds: fix build override fido2 dependency
Date: Thu, 29 Aug 2024 07:34:09 +0000
Message-ID: <324373.rc1735714589@nixpkgs.nixlore.dev>
In-Reply-To: <324373.patch.422d5611d10f@nixpkgs.nixlore.dev>
References: <324373@nixpkgs.nixlore.dev> <324373.patch.422d5611d10f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324373#discussion_r1735714589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ctap-keyring-device/default.nix b/pkgs/development/python-modules/ctap-keyring-device/default.nix
> @@ -5,28 +5,35 @@
> [...]
>    });
>  in
>  buildPythonPackage rec {
>    pname = "ctap-keyring-device";
>    version = "1.0.6";
> -  format = "setuptools";
> +  pyproject = true;
> +  build-system = [ setuptools-scm ];

This should be between postPatch and nativeBuildInputs. It is basically another list of inputs.
