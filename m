From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulk_extractor: init at 2.0.6
Date: Mon, 22 Jan 2024 00:01:47 +0000
Message-ID: <277945.rc1461225423@nixpkgs.nixlore.dev>
In-Reply-To: <277945.patch.01d482f26acd@nixpkgs.nixlore.dev>
References: <277945@nixpkgs.nixlore.dev> <277945.patch.01d482f26acd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277945#discussion_r1461225423
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bulk_extractor/package.nix b/pkgs/by-name/bu/bulk_extractor/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +      bulk_extractor is a C++ program that scans a disk image, a file, or a directory of files and extracts useful information without parsing the file system or file system structures. The results are stored in feature files that can be easily inspected, parsed, or processed with automated tools.
> +    '';
> +    mainProgram = "bulk_extractor";
> +    homepage = "https://github.com/simsong/bulk_extractor";
> +    downloadPage = "http://downloads.digitalcorpora.org/downloads/bulk_extractor/";
> +    changelog = "https://github.com/simsong/bulk_extractor/blob/v${finalAttrs.version}/ChangeLog";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = with platforms; linux;

I think this is too restrictive. Upstream seems to support both linux, macos and windows, and it would be reasonable to assume that it would work on other unixes as well.

```suggestion
    platforms = with platforms; unix ++ windows;
```
