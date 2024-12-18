From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] {alttpr-opentracker,am2rlauncher,avalonia-ilspy,clr-loader,dafny,formula,ilspycmd,inklecate,knossosnet}: update from .NET 6/7 to .NET 8
Date: Wed, 18 Dec 2024 10:29:22 +0000
Message-ID: <366067.rc1890000454@nixpkgs.nixlore.dev>
In-Reply-To: <366067.patch.0506ebefc193@nixpkgs.nixlore.dev>
References: <366067@nixpkgs.nixlore.dev> <366067.patch.0506ebefc193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366067#discussion_r1890000454
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
> @@ -21,20 +21,22 @@
> [...]
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";
>      sha256 = "cCQy5cSpJNiVZqgphURcnraEM0ZyXGhzJLb5AThNfPQ=";
>    };
>  
>    patches = [
>      # Remove dead nuget package source
>      ./remove-broken-sources.patch

The API this patch removes responds and the package builds without this patch, I think it's safe to remove.

```diff
-    # Remove dead nuget package source
-    ./remove-broken-sources.patc
```
