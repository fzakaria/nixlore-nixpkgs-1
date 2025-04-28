From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pod2mdoc: 0.0.10 -> 0.2, fix non-BSD build
Date: Mon, 28 Apr 2025 15:30:16 +0000
Message-ID: <402376.rc2063931161@nixpkgs.nixlore.dev>
In-Reply-To: <402376.patch.813ee96b7e3b@nixpkgs.nixlore.dev>
References: <402376@nixpkgs.nixlore.dev> <402376.patch.813ee96b7e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402376#discussion_r2063931161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pod2mdoc/package.nix b/pkgs/by-name/po/pod2mdoc/package.nix
> @@ -4,28 +4,35 @@
> [...]
> -    url = "http://mdocml.bsd.lv/pod2mdoc/snapshots/pod2mdoc-${version}.tgz";
> -    sha256 = "0nwa9zv9gmfi5ysz1wfm60kahc7nv0133n3dfc2vh2y3gj8mxr4f";
> +    url = "http://mdocml.bsd.lv/pod2mdoc/snapshots/pod2mdoc-${finalAttrs.version}.tgz";
> +    hash = "sha256-dPH+MfYdyHauClcD7N1zwjw4EPdtt9uQGCUh9OomsPw=";
>    };
>  
> +  # use compat_ohash instead of system ohash, which is BSD-specific
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
