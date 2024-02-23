From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] power-profiles-daemon: 0.13 -> 0.20
Date: Fri, 23 Feb 2024 23:37:07 +0000
Message-ID: <289748.rc1501270866@nixpkgs.nixlore.dev>
In-Reply-To: <289748.rc1494451135@nixpkgs.nixlore.dev>
References: <289748@nixpkgs.nixlore.dev> <289748.rc1494451135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289748#discussion_r1501270866
X-GitHub-Login: jtojnar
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

This comment referred to the `postCheck` block.

---

But if `powerprofilectl` is run in `checkPhase` as well then `patchShebangs --host` will not work there. But maybe we do not need to care about that as IIRC tests do not run anyway in cross.
