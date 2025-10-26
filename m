From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: document fetchurl more completely, follow doc conventions
Date: Sun, 26 Oct 2025 15:50:36 +0000
Message-ID: <300429.rc2463889597@nixpkgs.nixlore.dev>
In-Reply-To: <300429.patch.c3f10d8083b2@nixpkgs.nixlore.dev>
References: <300429@nixpkgs.nixlore.dev> <300429.patch.c3f10d8083b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300429#discussion_r2463889597
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -157,27 +157,385 @@ Here are security considerations for this scenario:
> [...]
> +fetchurl {
> +  url = "https://raw.githubusercontent.com/NixOS/nixpkgs/23.11/.version";
> +
> +  nativeBuildInputs = [ hello ];
> +
> +  downloadToTemp = true;
> +  postFetch = ''
> +    ${lib.getExe hello} >> $downloadedFile

The string-interpolated `hello` executable path has nothing to do with `nativeBuildInputs`, and is from `pkgsBuildHost` instead of `pkgsBuildBuild`. This defeats the purpose of using `nativeBuildInputs`.

```suggestion
    hello >> $downloadedFile
```

I created a PR with said fix to address the above issue:
- #455915
