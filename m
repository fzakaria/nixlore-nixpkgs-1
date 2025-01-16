From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MangoHud not loading with MANGOHUD=1 environment variable
Date: Thu, 16 Jan 2025 00:41:12 +0000
Message-ID: <372906.c2594219862@nixpkgs.nixlore.dev>
In-Reply-To: <372906@nixpkgs.nixlore.dev>
References: <372906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372906#issuecomment-2594219862
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report @rafalb8! I tried on my system and it looks like there's a libc++ ABI conflict with spdlog.

I'm running the stable version of NixOS 24.11 and it's not uncommon to run into incompatibilities mixing graphical packages from different nixpkgs versions (See https://github.com/NixOS/nixpkgs/issues/95808). Based on the metadata you posted, it seems like you are too?

If you try this, do you get a similar output?

```shell
> LD_DEBUG=libs MANGOHUD=1 vkgears 2>&1 | grep error
    937673:	/nix/store/jzgr19jv2rvsl18269xqixchhh9fp04s-libdecor-0.2.2/lib/libdecor-0.so.0: error: symbol lookup error: undefined symbol: png_free (fatal)
    937673:	vkgears: error: symbol lookup error: undefined symbol: gtk_progress_get_type (fatal)
    937673:	/nix/store/4gk773fqcsv4fh2rfkhs9bgfih86fdq8-gcc-13.3.0-lib/lib/libstdc++.so.6: error: version lookup error: version `CXXABI_1.3.15' not found (required by /nix/store/izliy5ycacnyh940mvsjd48m448wp6cb-spdlog-1.14.1/lib/libspdlog.so.1.14) (fatal)
    937673:	/nix/store/j5y84h45sgs8ri200agp2ffxnkydha9w-mesa-24.2.8-drivers/lib/libVkLayer_MESA_device_select.so: error: symbol lookup error: undefined symbol: vkGetDeviceProcAddr (fatal)
```

I don't run into this problem if I use mangohud from the stable channel.
