From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 23:28:27 +0000
Message-ID: <307880.rc1667493486@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667489268@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667489268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667493486
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cctools/meson.build b/pkgs/by-name/cc/cctools/meson.build
> @@ -0,0 +1,602 @@
> +# Build settings based on the upstream Xcode project.
> +# See: https://github.com/apple-oss-distributions/cctools/blob/main/cctools.xcodeproj/project.pbxproj

ah right, looking at the diff of the pbxproj makes sense for updates. perhaps there could be some check added to `postUnpack` like.

```bash
# if the hash changed, the meson file might need to be updated with updated sources / compiler flags.
echo 'e5105b1abcf550a574c2dd9493b4481dd7e0587f2c830fe3cbb85f4d5aed56e3  ${src.name}/cctools.xcodeproj/project.pbxproj'|sha256sum -c
```
