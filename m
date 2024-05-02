From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcr: remove build gnupg from runtime closure
Date: Thu, 02 May 2024 09:25:15 +0000
Message-ID: <263158.c2090001383@nixpkgs.nixlore.dev>
In-Reply-To: <263158@nixpkgs.nixlore.dev>
References: <263158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263158#issuecomment-2090001383
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: Looks like the closure size difference is solely from `/nix/store/xwxai26jl72gc37lgjvv1zj7bkxrpahy-gobject-introspection-wrapped-1.76.1/lib/girepository-1.0` no longer being pulled into the `GI_TYPELIB_PATH` of the wrapper due to `strictDeps = true`. I compared `nix-store --query --tree` diffs for out outputs.

There only minimal closure size change for `out`, though:

```ShelsSession
$ nix path-info -S /nix/store/jfj5dh5hgc4xq8jbydfl70qhbpxgnfcn-gcr-4.1.0 /nix/store/fk3d07vfqdxc185w36b57i4kxdx4ny3f-gcr-4.1.0
/nix/store/fk3d07vfqdxc185w36b57i4kxdx4ny3f-gcr-4.1.0	  995690720
/nix/store/jfj5dh5hgc4xq8jbydfl70qhbpxgnfcn-gcr-4.1.0	  995730264
$ nix path-info -S /nix/store/qk6vimy7wy6vwxbis595pmj40vqyzf6s-gcr-3.41.1 /nix/store/81byvdgb0dp3qqvikyiwrj8fq7pwzfrr-gcr-3.41.1
/nix/store/81byvdgb0dp3qqvikyiwrj8fq7pwzfrr-gcr-3.41.1	  519018928
/nix/store/qk6vimy7wy6vwxbis595pmj40vqyzf6s-gcr-3.41.1	  519058472
```

Not sure why Meson’s `find_program` does not support `HOST_PATH` but specifying gpg path through option should work. One difference is that it now uses `gpg` instead of `gpg2` symlink but hopefully there is no behavioural difference based on `argv[0]`.
