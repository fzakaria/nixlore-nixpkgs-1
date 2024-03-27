From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Mark ppc64 w/ ELFv2 as unsupported
Date: Wed, 27 Mar 2024 11:00:37 +0000
Message-ID: <295906.c2022484955@nixpkgs.nixlore.dev>
In-Reply-To: <295906@nixpkgs.nixlore.dev>
References: <295906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295906#issuecomment-2022484955
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay… Adélie's valgrind works with binaries produced by Adélie's GCC+musl toolchain. As does our valgrind with binaries from Adélie's toolchain. But Adélie's valgrind dies in the same manner as reported above with binaries from our GCC toolchain (glibc & musl, doesn't matter). So I guess something about our toolchain is breaking this?

I'll rework this to instead just mark the tests as unsupported, since they're definitely broken in this config - the ELFv2 patch comes from Adélie, and they don't run the tests there. Maybe we can also fetch [another ppc64 patch from them](https://git.adelielinux.org/adelie/packages/-/blob/be3b7892d5b03acf89043051d5a571067224f25d/user/valgrind/ppc64-support-tkill.patch), though I haven't tested if it works on glibc yet.
