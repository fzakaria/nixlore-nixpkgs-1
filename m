From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: remove `nix search` warning spam
Date: Sat, 17 May 2025 12:52:31 +0000
Message-ID: <407904.rc2094115380@nixpkgs.nixlore.dev>
In-Reply-To: <407904.patch.a249cd2ea279@nixpkgs.nixlore.dev>
References: <407904@nixpkgs.nixlore.dev> <407904.patch.a249cd2ea279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407904#discussion_r2094115380
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-aliases.nix b/pkgs/top-level/darwin-aliases.nix
> @@ -136,11 +127,11 @@ stubs
>    ### L ###
>  
>    libauto = throw "'darwin.libauto' has been removed, as it was broken and unmaintained"; # added 2024-05-10
> -  libresolvHeaders = lib.warn "darwin.libresolvHeaders: use `lib.getInclude darwin.libresolv`; this will be removed in 25.11" (
> +  libresolvHeaders = lib.warnOnInstantiate "darwin.libresolvHeaders: use `lib.getInclude darwin.libresolv`; this will be removed in 25.11" (

Seems to work:

```
nix-repl> "${darwin.libresolvHeaders}"
evaluation warning: darwin.libresolvHeaders: use `lib.getInclude darwin.libresolv`; this will be removed in 25.11
"/nix/store/q811742vhd5cfbz2chs0mnbxq6har5q2-libresolv-83-dev"

nix-repl> stdenv.mkDerivation { name = "test"; buildInputs = [ darwin.libresolvHeaders ]; }
evaluation warning: darwin.libresolvHeaders: use `lib.getInclude darwin.libresolv`; this will be removed in 25.11
evaluation warning: darwin.libresolvHeaders: use `lib.getInclude darwin.libresolv`; this will be removed in 25.11
evaluation warning: darwin.libresolvHeaders: use `lib.getInclude darwin.libresolv`; this will be removed in 25.11
«derivation /nix/store/wlxiznjqnpf5y207afz1yi2rlc6xhz23-test.drv»
```

I don’t know why it gets printed so many times in the latter case, but it probably doesn’t matter.
