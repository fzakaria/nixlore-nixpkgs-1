From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouroboros: init at 0.20.1
Date: Mon, 27 Nov 2023 13:48:30 +0000
Message-ID: <267080.rc1406188867@nixpkgs.nixlore.dev>
In-Reply-To: <267080.patch.76652adb6d52@nixpkgs.nixlore.dev>
References: <267080@nixpkgs.nixlore.dev> <267080.patch.76652adb6d52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267080#discussion_r1406188867
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ouroboros/default.nix b/pkgs/applications/networking/ouroboros/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  buildInputs = [
> +    protobufc
> +    dnsutils
> +    fuse
> +    libgcrypt
> +    openssl
> +    protobuf
> +    systemd

You marked `meta.platforms` as `unix`, but `systemd` is `linux`-only. Won't build on non-Linux, as OfBorg shows:
```
Cannot nix-instantiate `ouroboros' because:
error:
       … while evaluating the attribute 'buildInputs' of the derivation 'ouroboros-0.20.1'
[...]
       error: Package ‘systemd-254.3’ in /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-x86-44911362/pkgs/os-specific/linux/systemd/default.nix:769 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-apple-darwin"
```

Not sure if you want to bother with getting it working (and keeping it working) on Darwin, LMK what you think.
