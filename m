From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amarok: 2.9.71 -> 3.0.0
Date: Tue, 21 May 2024 08:23:27 +0000
Message-ID: <312550.rc1607868859@nixpkgs.nixlore.dev>
In-Reply-To: <312550.patch.c0c4913c7a77@nixpkgs.nixlore.dev>
References: <312550@nixpkgs.nixlore.dev> <312550.patch.c0c4913c7a77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312550#discussion_r1607868859
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/amarok/default.nix b/pkgs/applications/audio/amarok/default.nix
> @@ -1,23 +1,26 @@
> [...]
>    src = fetchurl {
> -    url = "mirror://kde/unstable/${pname}/${version}/${pname}-${version}.tar.xz";
> -    sha256 = "0kz8wixjmy4yxq2gk11ybswryxb6alfymd3bzcar9xinscllhh3a";
> +    url =
> +      let name = finalAttrs.pname;
> +          version = finalAttrs.version;
> +      in "mirror://kde/stable/${name}/${version}/${name}-${version}.tar.xz";
> +    sha256 = "sha256-FKh2eDBfrXagodrKVVpndf+mQuXrvMzs2R9JcJOZLBw=";

I suggest you use the following instead:
```nix
src = fetchurl {
  url = "mirror://kde/stable/amarok/${finalAttrs.version}/amarok-${finalAttrs.version}.tar.xz";
  hash = "sha256-FKh2eDBfrXagodrKVVpndf+mQuXrvMzs2R9JcJOZLBw=";
};
```

Just because the path has `amarok` in it, doesn't mean it should be substituted for the value of `pname`. It's entirely possible that someone overrides amarok and as a consequence changes the pname - the path shouldn't change in this scenario.
