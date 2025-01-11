From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: espanso (aarch64-darwin)
Date: Sat, 11 Jan 2025 23:18:18 +0000
Message-ID: <368673.c2585476096@nixpkgs.nixlore.dev>
In-Reply-To: <368673@nixpkgs.nixlore.dev>
References: <368673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368673#issuecomment-2585476096
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately they are doing the same thing -- just replace `<fp.h>` with `<math.h>` -- and this is in a *vendored* dependency that is getting compiled in [`source/espanso-modulo/build.rs`](https://github.com/espanso/espanso/blob/61aed0da285cd84a4d17a1cb4f2dd7ff8da95e66/espanso-modulo/build.rs).

So patching like this would be a little difficult, since the wx source is vendored as a zip archive, unzipped and compiled in the `build.rs`. Patching the build.rs to then patch `source/target/aarch64-apple-darwin/release/build/espanso-modulo-e027c9963c27e2e0/out/wx/src/png/pngpriv.h` seems pretty brittle.

I guess we could unzip, patch, then rezip?
