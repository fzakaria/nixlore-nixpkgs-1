From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gxml: init at 0.20.3
Date: Sun, 03 Mar 2024 10:49:57 +0000
Message-ID: <292024.rc1510237137@nixpkgs.nixlore.dev>
In-Reply-To: <292024.patch.184edcc5d4e8@nixpkgs.nixlore.dev>
References: <292024@nixpkgs.nixlore.dev> <292024.patch.184edcc5d4e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292024#discussion_r1510237137
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gx/gxml/package.nix b/pkgs/by-name/gx/gxml/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  propagatedBuildInputs = [
> +    libxml2
> +    glib
> +    libgee
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace gxml/gxml.pc.in --replace-fail "@prefix@/include" "@includedir@"

I doubt if this actually works (did you test building planify 4.5?), I don't see `includedir` being set in [configuration](https://gitlab.gnome.org/GNOME/gxml/-/blob/0.20.3/gxml/meson.build?ref_type=tags#L6) :

On 4b35466df18438d24b3e6a23cb783170a352975c:

```
$ cat $(nix-build -A gxml.dev)/lib/pkgconfig/gxml-0.20.pc | grep includedir
includedir=
Cflags: -I${includedir}/gxml-0.20
```

I pushed some small fixups for this, I think replacing this with `${placeholder "dev"}/include` should be good

(I also restricted meta.platforms to linux since the darwin build fails)
