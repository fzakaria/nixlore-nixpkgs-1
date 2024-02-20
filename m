From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw support gnutls
Date: Tue, 20 Feb 2024 14:32:23 +0000
Message-ID: <290003.rc1495923489@nixpkgs.nixlore.dev>
In-Reply-To: <290003.patch.936e2ce2e8c7@nixpkgs.nixlore.dev>
References: <290003@nixpkgs.nixlore.dev> <290003.patch.936e2ce2e8c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290003#discussion_r1495923489
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnutls/default.nix b/pkgs/development/libraries/gnutls/default.nix
> @@ -98,6 +100,9 @@ stdenv.mkDerivation rec {
>        "--with-unbound-root-key-file=${dns-root-data}/root.key"
>        (lib.withFeature withP11-kit "p11-kit")
>        (lib.enableFeature cxxBindings "cxx")
> +    ] ++ lib.optionals (stdenv.hostPlatform.isMinGW) [
> +      "--disable-non-suiteb-curves"

I feel that `--disable-non-suiteb-curves ` could use a comment. (Is it really mingw specific, or is it just to avoid mass-rebuilds?) I looked at the source briefly and it only says it "disables curves not in SuiteB" -- but I don't know what that is/means.

However, the build also succeeds without this configure flag. So what do we need it for?
