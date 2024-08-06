From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isync: 1.4.4 -> 1.5.0
Date: Tue, 06 Aug 2024 03:35:20 +0000
Message-ID: <331813.rc1704862825@nixpkgs.nixlore.dev>
In-Reply-To: <331813.patch.0d0de679ced9@nixpkgs.nixlore.dev>
References: <331813@nixpkgs.nixlore.dev> <331813.patch.0d0de679ced9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331813#discussion_r1704862825
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/isync/default.nix b/pkgs/tools/networking/isync/default.nix
> @@ -6,22 +6,17 @@
> [...]
>    pname = "isync";
> -  version = "1.4.4";
> +  version = "1.5.0";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/isync/${pname}-${version}.tar.gz";
> -    sha256 = "1zq0wwvmqsl9y71546dr0aygzn9gjjfiw19hlcq87s929y4p6ckw";
> +    url = "mirror://sourceforge/isync/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";

```suggestion
    url = "mirror://sourceforge/isync/isync-${finalAttrs.version}.tar.gz";
```

Using `finalAttrs.pname` here is a bad idea.  If `pname` is overridden like this, this url becomes invalid.

```nix
isync.overrideAttrs (old: { pname = old.pname + "-patched"; })
```

I think it is better to use `pname` (with `rec` or `let`) or just hardcode `isync`.
