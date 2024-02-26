From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.6.2 for x86_64-darwin
Date: Mon, 26 Feb 2024 17:12:31 +0000
Message-ID: <289999.rc1503010198@nixpkgs.nixlore.dev>
In-Reply-To: <289999.rc1501875779@nixpkgs.nixlore.dev>
References: <289999@nixpkgs.nixlore.dev> <289999.rc1501875779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289999#discussion_r1503010198
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
> @@ -1,149 +1,253 @@
> [...]
> +      lib/libexpat.dylib \
> +      lib/libicudata.60.2.dylib \
> +      lib/libicuuc.60.2.dylib \
> +      lib/libxerces-c-3.2.dylib \
> +
> +    # Install all remaining libs
> +    install -m 755 -d "$out/lib"
> +    install -m 644 -t "$out/lib" *.so *.so.* "lib/"*.dylib

> I think tracking the installed libraries is easier in the long run and we don#t miss deleting some.
> 
> Also if this is using openssl 1.0.2 we should mark the package as insecure.

Probably. I'll mark it as insecure. But I do see it using the paid for extended support version of openssl-1.0.2zh. This has some security patches beyond what the open source 1.0.2 version has, though I would assume that they are not all patched.
