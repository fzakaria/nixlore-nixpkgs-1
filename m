From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] upscaler: init at 1.4.0
Date: Tue, 19 Nov 2024 06:16:00 +0000
Message-ID: <356497.rc1847700881@nixpkgs.nixlore.dev>
In-Reply-To: <356497.patch.6da00ff00301@nixpkgs.nixlore.dev>
References: <356497@nixpkgs.nixlore.dev> <356497.patch.6da00ff00301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356497#discussion_r1847700881
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upscayl-ncnn/package.nix b/pkgs/by-name/up/upscayl-ncnn/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  version = "20240601-103425";
> +
> +  src = fetchFromGitHub {
> +    owner = "upscayl";
> +    repo = "upscayl-ncnn";
> +    rev = "refs/tags/${finalAttrs.version}";
> +    hash = "sha256-rGnjL+sU5x3VXHnvuYXVdxGmHdj9eBkIZK3CwL89lN0=";
> +    fetchSubmodules = true;

This is failing in [Ofborg](https://logs.ofborg.org/?attempt_id=cdbcd30c-2707-4d67-9b8f-7335e4dd04d1&key=nixos%2Fnixpkgs.356497) as the submodules use SSH, but we should actually be able to drop this as we're using the system equivalents
```suggestion
```
