From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pen: init at 0.34.1
Date: Sat, 22 Feb 2025 23:40:03 +0000
Message-ID: <383640.rc1966625787@nixpkgs.nixlore.dev>
In-Reply-To: <383640.rc1966624841@nixpkgs.nixlore.dev>
References: <383640@nixpkgs.nixlore.dev> <383640.rc1966624841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383640#discussion_r1966625787
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pen/package.nix b/pkgs/by-name/pe/pen/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "pen";
> +  version = "0.34.1";
> +
> +  src = fetchzip {
> +    url = "https://siag.nu/pub/pen/pen-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-dBxqjLeRNhPgftZ3IYBh97FwkdX3Bp0Iu37HGTuYhYY=";
> +  };

huh the actual file is exctly the same but the nix hash is different?
actually maybe i committed an incorrect hash (or a hash for 0.34.0 somehow cause i was testing that version before i updated to 0.34.1?? somehow)

cause i'm getting
```
❯ nix build .#pen
error: hash mismatch in fixed-output derivation '/nix/store/j7kg45cbknirrnxcq6jhxp6wh0d6nb8c-source.drv':
        likely URL: https://siag.nu/pub/pen/pen-0.34.1.tar.gz
         specified: sha256-dBxqjLeRNhPgftZ3IYBh97FwkdX3Bp0Iu37HGTuYhYY=
            got:    sha256-XNHUUGPv0Tf04pLKQo5j4W0XegP8KOiwdyyr8fko6vs=
error: 1 dependencies of derivation '/nix/store/zgbscjvn3k7fr7355f60n2r4f281sw3m-pen-0.34.1.drv' failed to build
```
right now, but it was building before i ran `nix gc`
(you can see both the file from feb 20 and today above)
