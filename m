From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inshellisense: 0.0.1-rc.12 -> 0.0.1-rc.14
Date: Mon, 22 Apr 2024 19:18:02 +0000
Message-ID: <304336.rc1575252767@nixpkgs.nixlore.dev>
In-Reply-To: <304336.rc1575207024@nixpkgs.nixlore.dev>
References: <304336@nixpkgs.nixlore.dev> <304336.rc1575207024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304336#discussion_r1575252767
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inshellisense/package.nix b/pkgs/by-name/in/inshellisense/package.nix
> @@ -21,7 +21,10 @@ buildNpmPackage rec {
>    #
>    # when `node-gyp` tries to build the dep. The below allows `npm` to download the prebuilt binary.
>    makeCacheWritable = stdenv.isDarwin;
> -  nativeBuildInputs = lib.optional stdenv.isDarwin cacert;
> +  nativeBuildInputs = lib.optionals stdenv.isDarwin [
> +    cacert
> +    patchelf

I added it because during the `fixupPhase` the build log contains dozens of lines saying:
```
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
```

The build does succeed without it, and I'm not sure why it's needed, but it made those messages go away which seemed good? ¯\_(ツ)_/¯
