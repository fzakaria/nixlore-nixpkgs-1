From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.patchNupkgs: fix patchelf usage
Date: Tue, 03 Dec 2024 13:34:56 +0000
Message-ID: <361450.c2514574520@nixpkgs.nixlore.dev>
In-Reply-To: <361450@nixpkgs.nixlore.dev>
References: <361450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361450#issuecomment-2514574520
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood after discussing with a few .NET maintainers on discord, they pointed out that:

- `libicui18n.so` and `libicuuc.so` are dynamically loaded by `libSystem.Globalization.Native.so`;
- `libz.so` was only loaded by .NET 8, in .NET 9 they've switched to a statically built version of `zlib-ng`;
- `libssl.so.3` is dynamically loaded by `libSystem.Security.Cryptography.Native.OpenSsl.so`.

So technically we do not need to `patchelf` the apphosts themselves, but we could instead patch them on the SDKs/runtimes and not need to patch any apphost at all unless if it's a self-contained deployment.

What do you think about this?
