From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] janus-gateway: fix build, 1.2.3 -> 1.2.4
Date: Sun, 20 Oct 2024 22:43:29 +0000
Message-ID: <350103.rc1807959823@nixpkgs.nixlore.dev>
In-Reply-To: <350103.patch.ff111f8105bf@nixpkgs.nixlore.dev>
References: <350103@nixpkgs.nixlore.dev> <350103.patch.ff111f8105bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350103#discussion_r1807959823
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/janus-gateway/default.nix b/pkgs/servers/janus-gateway/default.nix
> @@ -44,6 +44,8 @@ stdenv.mkDerivation rec {
>  
>    makeFlags = [
>      "BORINGSSL_LIBS=-L${lib.getLib boringssl}/lib"
> +    # Linkding with CXX because boringssl static libraries depend on C++ stdlib.

Is it worth linking to https://github.com/meetecho/janus-gateway/issues/3456 here? Hopefully it'll be fixed upstream and we can remove this then.
