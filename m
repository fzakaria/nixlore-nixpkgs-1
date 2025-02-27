From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: simplify usage of headers
Date: Thu, 27 Feb 2025 21:29:23 +0000
Message-ID: <385341.rc1974361618@nixpkgs.nixlore.dev>
In-Reply-To: <385341.rc1974259424@nixpkgs.nixlore.dev>
References: <385341@nixpkgs.nixlore.dev> <385341.rc1974259424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385341#discussion_r1974361618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
> @@ -86,7 +87,17 @@ let
>    common = platform: {
>      inherit pname version meta;
>      src = fetcher version (get tags platform) (get hashes platform);
> -    passthru.headers = headersFetcher version hashes.headers;
> +    passthru =
> +      let
> +        headers-packed = headersFetcher version hashes.headers;

Also then we would need to regen all sources which will take a while.
