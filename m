From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: patch `libxl` to search for `qemu-system-i386` properly
Date: Wed, 18 Dec 2024 10:02:50 +0000
Message-ID: <365890.c2550896910@nixpkgs.nixlore.dev>
In-Reply-To: <365890@nixpkgs.nixlore.dev>
References: <365890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365890#issuecomment-2550896910
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, are you certain that modifying `dm` won't introduce issues in other functions in `libxl_{create,dm}.c`?

I don't know if you're referring to the `dm` at `libxl__domain_build_info_setdefault()` or at `libxl__domain_device_model()` but I think it should fine in both cases.

In `libxl__domain_device_model()` it just declared `dm` at start as `char*`, and grab the value from `qemu_xen_path` (thus `QEMU_XEN_PATH`), so I guess everything happen within `libxl__domain_device_model()` are just informative and nothing get changed. Same thing for the `dm` at `libxl__domain_build_info_setdefault()`.

However I'm not certain what will happen if we alter data via `b_info->`, so I prefer just change the `libxl__domain_device_model()` and it resolving to a proper `qemu-system-i386` for the caller to check.
