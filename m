From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-files: fix tests involving io-uring
Date: Mon, 19 May 2025 06:33:33 +0000
Message-ID: <408602.rc2094937776@nixpkgs.nixlore.dev>
In-Reply-To: <408602.rc2094927244@nixpkgs.nixlore.dev>
References: <408602@nixpkgs.nixlore.dev> <408602.rc2094927244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408602#discussion_r2094937776
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-files/package.nix b/pkgs/by-name/co/cosmic-files/package.nix
> @@ -33,6 +38,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    nativeBuildInputs = [
>      just
>      libcosmicAppHook
> +    jq
> +    gnused

We could manually override `PATH` in `checkPhase` like so:

```
# Since `nativeCheckInputs` doesn't exist, this is a temporary workaround
PATH=$PATH:${jq}/bin:${gnused}/bin
export PATH
```
