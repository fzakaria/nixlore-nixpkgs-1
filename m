From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aegisub: 3.3.3 -> 11
Date: Tue, 03 Sep 2024 20:16:24 +0000
Message-ID: <337875.rc1742635247@nixpkgs.nixlore.dev>
In-Reply-To: <337875.patch.83a5df546b33@nixpkgs.nixlore.dev>
References: <337875@nixpkgs.nixlore.dev> <337875.patch.83a5df546b33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337875#discussion_r1742635247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aegisub/package.nix b/pkgs/by-name/ae/aegisub/package.nix
> @@ -1,158 +1,295 @@
> [...]
> +    cp -r --no-preserve=mode ${gtest_patch} subprojects/packagecache/gtest-1.8.1-1-wrap.zip
> +    cp -r --no-preserve=mode ${boost} subprojects/packagecache/boost_1_74_0.tar.gz
> 
> -  strictDeps = true;
> +    meson subprojects packagefiles --apply bestsource
> +    meson subprojects packagefiles --apply avisynth
> +    meson subprojects packagefiles --apply vapoursynth
> +    meson subprojects packagefiles --apply ffms2

```suggestion
    for project in bestsource avisynth vapoursynth ffms2; do
      meson subprojects packagefiles --apply $project
    done
```
