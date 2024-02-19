From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] power-profiles-daemon: 0.13 -> 0.20
Date: Mon, 19 Feb 2024 12:27:28 +0000
Message-ID: <289748.rc1494476367@nixpkgs.nixlore.dev>
In-Reply-To: <289748.rc1494451135@nixpkgs.nixlore.dev>
References: <289748@nixpkgs.nixlore.dev> <289748.rc1494451135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289748#discussion_r1494476367
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/power-profiles-daemon/default.nix b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
> @@ -95,13 +91,13 @@ stdenv.mkDerivation rec {
> [...]
>        tests/integration-test.py \
>        tests/unittest_inspector.py
> +
> +    patchShebangs --host \
> +      src/powerprofilesctl
>    '';
>  
>    postCheck = ''

We can't, the integration test suite is running powerprofilectl (in the checkPhase). We'll lack pygobject in the python path if we don't patch the shebang in the patchPhase.
