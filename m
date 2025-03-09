From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sfml: 2.5.1 -> 2.6.2
Date: Sun, 09 Mar 2025 23:28:48 +0000
Message-ID: <388455.rc1986448138@nixpkgs.nixlore.dev>
In-Reply-To: <388455.patch.fc9df6f6ad62@nixpkgs.nixlore.dev>
References: <388455@nixpkgs.nixlore.dev> <388455.patch.fc9df6f6ad62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388455#discussion_r1986448138
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sf/sfml/package.nix b/pkgs/by-name/sf/sfml/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +      It is written in C++, and has bindings for various languages such as C, .Net, Ruby, Python.
> +    '';
> +    license = lib.licenses.zlib;
> +    maintainers = [ lib.maintainers.astsmtl ];
> +    platforms = lib.platforms.unix;
> +    badPlatforms = [
> +      # error: implicit instantiation of undefined template 'std::char_traits<unsigned int>'
> +      lib.systems.inspect.patterns.isDarwin

Seemingly related to https://github.com/SFML/SFML/pull/2885
