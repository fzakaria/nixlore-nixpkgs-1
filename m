From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SCons: Add patch for aarch64-darwin
Date: Thu, 03 Oct 2024 17:20:37 +0000
Message-ID: <346207.rc1786590694@nixpkgs.nixlore.dev>
In-Reply-To: <346207.patch.d9109f5cef9f@nixpkgs.nixlore.dev>
References: <346207@nixpkgs.nixlore.dev> <346207.patch.d9109f5cef9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346207#discussion_r1786590694
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scons/package.nix b/pkgs/by-name/sc/scons/package.nix
> @@ -14,6 +14,7 @@ python3Packages.buildPythonApplication rec {
>  
>    patches = [
>      ./env.patch
> +    ./etc_paths.d.patch

It is recommended to use `fetchpatch` over adding files to nixpkgs:

```suggestion
    # https://github.com/SCons/scons/pull/4603
    (fetchpatch {
      name = "etc_paths.d.patch";
      url = "https://github.com/SCons/scons/commit/2d5e3a40a613225b329776ab9dbd9abcd2d24222.patch";
      hash = "sha256-N1xQOvsPTi7a2maEZJQVu6vJ9AoWMqDOsScXHp9KuXI=";
    })
```
