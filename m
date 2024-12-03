From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyfetch: include pciutils as a dependency
Date: Tue, 03 Dec 2024 05:16:35 +0000
Message-ID: <361261.rc1867067826@nixpkgs.nixlore.dev>
In-Reply-To: <361261.patch.143952b7d307@nixpkgs.nixlore.dev>
References: <361261@nixpkgs.nixlore.dev> <361261.patch.143952b7d307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361261#discussion_r1867067826
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyfetch/package.nix b/pkgs/by-name/hy/hyfetch/package.nix
> @@ -21,6 +22,7 @@ python3Packages.buildPythonApplication rec {
>  
>    dependencies = [
>      python3Packages.typing-extensions
> +    pciutils

This doesn't add `lspci` to `$PATH`. We should instead use a wrapper argument

```nix
  makeWrapperArgs = [
    "--prefix"
    "PATH"
    ":"
    (lib.makeBinPath [ pciutils ])
  ];
```
