From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: clean up
Date: Fri, 20 Jun 2025 17:38:27 +0000
Message-ID: <418218.rc2159434128@nixpkgs.nixlore.dev>
In-Reply-To: <418218.rc2159410437@nixpkgs.nixlore.dev>
References: <418218@nixpkgs.nixlore.dev> <418218.rc2159410437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418218#discussion_r2159434128
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -91,16 +82,11 @@ stdenv.mkDerivation (finalAttrs: {
>      cp ./packages/desktop-client/package.json $out/lib/actual/packages/desktop-client
>      cp -r packages/desktop-client/build $out/lib/actual/packages/desktop-client/build
>  
> -    # Re-create node_modules/ to contain just production packages required for
> -    # sync-server itself, using existing offline cache. This will also now build
> -    # binaries.

I think `yarn workspaces focus @actual-app/sync-server --production` is pretty self-explanatory.
