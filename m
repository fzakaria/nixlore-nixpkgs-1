From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] janus-gateway: fix build, 1.2.3 -> 1.2.4
Date: Mon, 21 Oct 2024 13:11:16 +0000
Message-ID: <350103.rc1808794032@nixpkgs.nixlore.dev>
In-Reply-To: <350103.rc1807959823@nixpkgs.nixlore.dev>
References: <350103@nixpkgs.nixlore.dev> <350103.rc1807959823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350103#discussion_r1808794032
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/janus-gateway/default.nix b/pkgs/servers/janus-gateway/default.nix
> @@ -44,6 +44,8 @@ stdenv.mkDerivation rec {
>  
>    makeFlags = [
>      "BORINGSSL_LIBS=-L${lib.getLib boringssl}/lib"
> +    # Linkding with CXX because boringssl static libraries depend on C++ stdlib.

Exactly.
