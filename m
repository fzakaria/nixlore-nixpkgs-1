From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: link against Nix dependencies, fix Darwin builds, and add NixOS module
Date: Sun, 22 Dec 2024 16:03:15 +0000
Message-ID: <365493.rc1894980097@nixpkgs.nixlore.dev>
In-Reply-To: <365493.patch.3366b27e594b@nixpkgs.nixlore.dev>
References: <365493@nixpkgs.nixlore.dev> <365493.patch.3366b27e594b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365493#discussion_r1894980097
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluent-bit/package.nix b/pkgs/by-name/fl/fluent-bit/package.nix
> @@ -1,83 +1,145 @@
> [...]
>    pname = "fluent-bit";
>    version = "3.2.2";
>  
>    src = fetchFromGitHub {
>      owner = "fluent";
>      repo = "fluent-bit";
> -    rev = "v${finalAttrs.version}";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```

`fetchFromGitHub` gained a new `tag` parameter. :)
