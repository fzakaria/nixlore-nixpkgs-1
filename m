From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: do not set snapshot toolchain for native builds
Date: Fri, 03 Nov 2023 16:17:58 +0000
Message-ID: <264326.rc1381940254@nixpkgs.nixlore.dev>
In-Reply-To: <264326.patch.216eb7c11cf0@nixpkgs.nixlore.dev>
References: <264326@nixpkgs.nixlore.dev> <264326.patch.216eb7c11cf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264326#discussion_r1381940254
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -370,7 +370,10 @@ let
>        # https://github.com/chromium/chromium/blob/d36462cc9279464395aea5e65d0893d76444a296/build/config/BUILDCONFIG.gn#L17-L44
>        custom_toolchain = "//build/toolchain/linux/unbundle:default";
>        host_toolchain = "//build/toolchain/linux/unbundle:host";

Why do we keep 
```
host_toolchain = "//build/toolchain/linux/unbundle:host";
```

---

#229265 changed this from `:default` to `:host`.

And reverting this to `:default` for non-cross builds removes another ~4k build steps.


```suggestion
      host_toolchain = "//build/toolchain/linux/unbundle:default";
```
