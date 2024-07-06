From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 14:33:56 +0000
Message-ID: <307880.rc1667375728@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667252228@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667252228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667375728
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
> @@ -0,0 +1,184 @@
> [...]
> +
> +  postUnpack = ''
> +    unpackFile '${xnu}'
> +  '';
> +
> +  patches = [
> +    # Use std::atomic for atomics.
> +    ./0004-Use-std-atomics-and-std-mutex.patch

I expanded the comment to explain that it’s replacing private API usage.
