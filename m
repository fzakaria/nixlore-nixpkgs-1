From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.6.2 for x86_64-darwin
Date: Mon, 26 Feb 2024 17:05:35 +0000
Message-ID: <289999.rc1503000181@nixpkgs.nixlore.dev>
In-Reply-To: <289999.rc1501875779@nixpkgs.nixlore.dev>
References: <289999@nixpkgs.nixlore.dev> <289999.rc1501875779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289999#discussion_r1503000181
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

> Yeah we had it like this before. It was something like
> 
> ```
>     install -m 644 -t "$out/lib/${pname}" \
>       libgoogleurl.so.59 \
>       libssoclient.so \
>       libvim-types.so libvmacore.so libvmomi.so \
>       libcurl.so.4 libcrypto.so.1.0.2 libssl.so.1.0.2
> ```
> 
> So it may be better to just list them in an allowlist fashion since there are as many being installed as being deleted.

I'll make the change back to the explicit inclusion of libs.
