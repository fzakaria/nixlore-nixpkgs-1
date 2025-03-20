From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz-after-bootstrap: init at & 5.6.4 add to release blockers
Date: Thu, 20 Mar 2025 21:39:38 +0000
Message-ID: <391569.rc2006493979@nixpkgs.nixlore.dev>
In-Reply-To: <391569.patch.f8a7c481392a@nixpkgs.nixlore.dev>
References: <391569@nixpkgs.nixlore.dev> <391569.patch.f8a7c481392a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391569#discussion_r2006493979
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/xz/xz-after-bootstrap.nix b/pkgs/tools/compression/xz/xz-after-bootstrap.nix
> @@ -0,0 +1,85 @@
> [...]
> +  preConfigure = ''
> +    ./autogen.sh
> +  '';
> +
> +  postPhases = [ "compareArtifacts" ];
> +
> +  compareArtifacts = ''
> +    diff $out/lib/liblzma.so ${xz.out}/lib/liblzma.so

```suggestion
    diff $out/lib/liblzma.so ${xz.out}/lib/liblzma${lib.optionalString stdenv.hostPlatform.hasSharedLibraries stdenv.hostPlatform.extensions.sharedLibrary}
```
Should fix building on Darwin
