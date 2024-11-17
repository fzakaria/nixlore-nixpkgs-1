From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] upscaler: init at 1.4.0
Date: Sun, 17 Nov 2024 03:18:10 +0000
Message-ID: <356497.rc1845280349@nixpkgs.nixlore.dev>
In-Reply-To: <356497.patch.6da00ff00301@nixpkgs.nixlore.dev>
References: <356497@nixpkgs.nixlore.dev> <356497.patch.6da00ff00301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356497#discussion_r1845280349
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upscayl-ncnn/package.nix b/pkgs/by-name/up/upscayl-ncnn/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  pname = "upscayl-ncnn";
> +
> +  src = fetchFromGitHub {
> +    rev = finalAttrs.version;
> +    hash = "sha256-rGnjL+sU5x3VXHnvuYXVdxGmHdj9eBkIZK3CwL89lN0=";
> +    owner = "upscayl";
> +    repo = "upscayl-ncnn";
> +    fetchSubmodules = true;

```suggestion
    owner = "upscayl";
    repo = "upscayl-ncnn";
    rev = "refs/tags/${finalAttrs.version}";
    hash = "sha256-rGnjL+sU5x3VXHnvuYXVdxGmHdj9eBkIZK3CwL89lN0=";
    fetchSubmodules = true;
```
Nit about ordering, but using `refs/tags` is good practice
