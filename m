From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: warn if clang's `--target` option is used on a wrapped compiler
Date: Wed, 29 Jan 2025 09:51:09 +0000
Message-ID: <323869.c2621159198@nixpkgs.nixlore.dev>
In-Reply-To: <323869@nixpkgs.nixlore.dev>
References: <323869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323869#issuecomment-2621159198
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've hit an issue related to this change in the limine package, from what I understand we should be passing the unwrapped clang to use for the UEFI target right? there's #377696 that does this but I haven't reviewed it yet. it would be awesome if we had a UEFI toolchain in nixpkgs to not have to do that workaround

> How about this? If a custom target is used, we exec the unwrapped compiler, to make it as likely as possible that simple uses with no libraries will work. Additionally, if it's not on a list of targets we consider safe (which should definitely include bpf and probably also wasm but not wasi), we warn before execing?

This seems to be a perfect solution for packages that target UEFI and only depend on vendored-in dependencies
