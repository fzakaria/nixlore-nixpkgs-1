From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cffi: fix tests on FreeBSD
Date: Mon, 18 Nov 2024 01:00:43 +0000
Message-ID: <329076.rc1845719070@nixpkgs.nixlore.dev>
In-Reply-To: <329076.patch.77787905e73b@nixpkgs.nixlore.dev>
References: <329076@nixpkgs.nixlore.dev> <329076.patch.77787905e73b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329076#discussion_r1845719070
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
> @@ -57,6 +48,11 @@ else
>          --replace '/usr/include/libffi' '${lib.getDev libffi}/include'
>      '';
>  
> +    disabledTests = lib.optionals stdenv.isFreeBSD [

```suggestion
    disabledTests = lib.optionals stdenv.hostPlatform.isFreeBSD [
```

see https://github.com/NixOS/nixpkgs/pull/341407
