From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.6.2 for x86_64-darwin
Date: Sun, 25 Feb 2024 18:47:02 +0000
Message-ID: <289999.rc1501875779@nixpkgs.nixlore.dev>
In-Reply-To: <289999.patch.a5c2fa9641a0@nixpkgs.nixlore.dev>
References: <289999@nixpkgs.nixlore.dev> <289999.patch.a5c2fa9641a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289999#discussion_r1501875779
X-GitHub-Login: SuperSandro2000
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

How any are those? If we just want to install a few, we maybe want to list those instead the ones we delete.
