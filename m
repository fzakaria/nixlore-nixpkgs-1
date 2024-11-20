From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: 2024.9.0 -> 2024.11.0
Date: Wed, 20 Nov 2024 10:11:51 +0000
Message-ID: <350601.rc1850016388@nixpkgs.nixlore.dev>
In-Reply-To: <350601.rc1849365958@nixpkgs.nixlore.dev>
References: <350601@nixpkgs.nixlore.dev> <350601.rc1849365958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350601#discussion_r1850016388
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
> @@ -28,7 +28,7 @@ buildNpmPackage rec {
>  
>    nodejs = nodejs_20;
>  
> -  npmDepsHash = "sha256-L7/frKCNlq0xr6T+aSqyEQ44yrIXwcpdU/djrhCJNNk=";
> +  npmDepsHash = "sha256-YzhCyNMvfXGmgOpl3qWj1Pqd1hY8CJ9QLwQds5ZMnqg=";
>  
>    nativeBuildInputs = [
>      (python3.withPackages (ps: with ps; [ setuptools ]))

Looks like they aren't even using `node-gyp`.

WIth the 2024.11.0 release, putting `rm node_modules/@electron/node-gyp/configure.js` [before the `npm rebuild` command](https://github.com/NixOS/nixpkgs/blob/f5a231b9ef276ce0d5f4cd37834ac0caf9fab62a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh#L104), bitwarden-cli still builds. Just to make sure doing the same in the older 2024.9.0 version with `rm node_modules/node-gyp/configure.js` (electron hasn't forked node-gyp in that time) the build fails as expected with it not finding the configure script.

However the strange thing is I can delete the whole `node-gyp` directory in both 2024.9.0 and 2024.11.0 releases and the build still passes, is it possible that it wasn't even used before?
