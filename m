From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fltk14: 1.4.x-2021-12-21 -> 1.4.4, refactor
Date: Sat, 30 Aug 2025 12:20:25 +0000
Message-ID: <401257.rc2311921626@nixpkgs.nixlore.dev>
In-Reply-To: <401257.rc2311817296@nixpkgs.nixlore.dev>
References: <401257@nixpkgs.nixlore.dev> <401257.rc2311817296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401257#discussion_r2311921626
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fltk/default.nix b/pkgs/development/libraries/fltk/default.nix
> @@ -1,5 +1,201 @@
> [...]
> +        moveAppBundles "$app"
> +      done
> +    '';
> +
> +  postFixup = ''
> +    substituteInPlace $out/bin/fltk-config \
> +      --replace "/$out/" "/"
> +  '';

Not exactly, but it definitely is still needed. Without it:

```console
$ ./result/bin/fltk-config --cc --libs
/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/gcc
/nix/store/8spr669m2almkln8crjpiv9vc88r9g53-fltk-1.4.4//nix/store/8spr669m2almkln8crjpiv9vc88r9g53-fltk-1.4.4/lib/libfltk.a

$ ./result/bin/fltk-config --cc --libs
/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/gcc
/nix/store/2w74z6yw8nh66dvhn541x0278rsgyxh6-fltk-1.3.8//nix/store/2w74z6yw8nh66dvhn541x0278rsgyxh6-fltk-1.3.8/lib/libfltk.a
```

I can't come up with a good comment explaining it because I haven't dug deep enough to truly understand what is causing that.

I'll make them both `--replace-fail`s, at least.
