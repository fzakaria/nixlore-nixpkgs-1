From: "dan-smetana" <dan-smetana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: canon-cups-ufr2 5.70 prints blank pages for Canon MF743CDW
Date: Sun, 04 Aug 2024 11:03:28 +0000
Message-ID: <310013.c2267501079@nixpkgs.nixlore.dev>
In-Reply-To: <310013@nixpkgs.nixlore.dev>
References: <310013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310013#issuecomment-2267501079
X-GitHub-Login: dan-smetana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same issue with my MF750C series printer. Black and white printing worked fine for me, but not color.

I was able to figure out what caused the issue and fix it.

In the README file included with the driver, it mentions that color printing may require `libjpeg`. Additionally, `libgcrypt` may be required for certain printers/features.

![image](https://github.com/user-attachments/assets/a6149bd9-d90f-4d54-9d74-5295ad808b84)

To fix this issue, two things need to be done. First, the above two libraries must be added. Second, `dontPatchELF = true` needs to be set. This prevents `patchelf --shrink-rpath` from being called and is necessary because the driver binaries use `dlopen` to load the libraries at runtime rather than specifying them in `DT_NEEDED`. As a result, `patchelf --shrink-rpath`, not knowing they are needed, will remove the libraries from the `RPATH`, causing `dlopen` to be unable to find them.

Here's a PR with my fix which also updates the driver to its latest version -- 6.00: https://github.com/NixOS/nixpkgs/pull/332213
