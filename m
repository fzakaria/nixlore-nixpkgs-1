From: "WaffleLapkin" <WaffleLapkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Thu, 28 Nov 2024 14:49:06 +0000
Message-ID: <309327.rc1862329556@nixpkgs.nixlore.dev>
In-Reply-To: <309327.patch.3be662c31b6c@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.patch.3be662c31b6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r1862329556
X-GitHub-Login: WaffleLapkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/package.nix b/pkgs/by-name/ol/olympus/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    inherit rev;
> +    owner = "EverestAPI";
> +    repo = "Olympus";
> +    fetchSubmodules = true; # Required. See upstream's README.
> +    hash = "sha256-SjSdcYAO6Do+OkHPMut+V7VwqBBFIkeHl8gjDIwocc0=";

I'm pretty sure this hash is incorrect.
```suggestion
    hash = "sha256-UPAn9Rbm2IlxMJ/O69WXHugIc+22w+B5i6iLkCcsfQ8=";
```

I'm using this PR as a source for nixpkgs from which I get olympus and a `nix flake update` today started causing the following error:
```
error: hash mismatch in fixed-output derivation '/nix/store/f4dzmgcympxn74wqh5bg8sc0f6r411nv-source.drv':
         specified: sha256-SjSdcYAO6Do+OkHPMut+V7VwqBBFIkeHl8gjDIwocc0=
            got:    sha256-UPAn9Rbm2IlxMJ/O69WXHugIc+22w+B5i6iLkCcsfQ8=
error: 1 dependencies of derivation '/nix/store/307cj78b4fivxcxp12777pgxvfbl3v3l-olympus-24.11.23.03.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lahq5wckigm2rnwy3jalxgyjw6yd0xxm-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mnklzqg518wf2zr75aqwadxxi9qw5w7k-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/238wcfmgnppa9ljl8c3yz8a0551siwax-nixos-system-polaris-25.05.20241119.23e89b7.drv' failed to build
```
