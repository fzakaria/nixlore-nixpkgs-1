From: "olivia-fl" <olivia-fl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] mesa: 24.3.4 -> 25.0.1
Date: Wed, 19 Feb 2025 20:11:34 +0000
Message-ID: <383432.rc1962311203@nixpkgs.nixlore.dev>
In-Reply-To: <383432.patch.afe2ba39e434@nixpkgs.nixlore.dev>
References: <383432@nixpkgs.nixlore.dev> <383432.patch.afe2ba39e434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383432#discussion_r1962311203
X-GitHub-Login: olivia-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -227,6 +224,7 @@ in stdenv.mkDerivation {
>    ] ++ lib.optionals needNativeCLC [
>      (lib.mesonOption "intel-clc" "system")

```suggestion
    (lib.mesonOption "intel-clc" "system")
```

I believe intel-clc is no longer necessary, it's handled by precomp-compiler now. The two usage sites are [here][1] and [here][2]. I believe the plan is to remove it in the future. Same thing for `install-intel-clc` and `install-precomp-compiler`.

[1]: https://gitlab.freedesktop.org/mesa/mesa/-/blob/3a8abfa39b73d7fbb68492be864626fdff9c3ebc/meson.build#L323
[2]: https://gitlab.freedesktop.org/mesa/mesa/-/blob/3a8abfa39b73d7fbb68492be864626fdff9c3ebc/meson.build#L323
