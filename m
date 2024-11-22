From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 7zz: Code execution vulnerability (CVE-2024-11477)
Date: Fri, 22 Nov 2024 02:51:15 +0000
Message-ID: <358040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358040
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## 7zz

https://www.zerodayinitiative.com/advisories/ZDI-24-1532/ reports an integer underflow vulnerability allowing code execution in 7-zip unpacking zstandard (zstd) archives.

Reported fixed in 7-zip 24.07, and thus the same version of `7zz` (which is the official Linux CLI for 7-zip).

nixpkgs `master` already has 24.08, but `nixos-24.05` has [`7zz 24.05`](https://github.com/NixOS/nixpkgs/blob/e8c38b73aeb218e27163376a2d617e61a2ad9b59/pkgs/tools/archivers/7zz/default.nix#L28).

The key fix to the issue appears to be here:

https://github.com/mcmilk/7-Zip/commit/14d4b3f5e43e1c9bf23d314dcb8fb76887f6e855#diff-896855d0e24931a930fa2e2a5e6c4a92d3589a70c1f8436d76e0f3c673888624L1311

I have not thoroughly analysed this code.

The first vulnerable release that includes this code seems to be `v24.01`, whose beta was [announced](https://sourceforge.net/p/sevenzip/discussion/45797/thread/de1d20a156/) 2024-01-30, but while `v24.01` it does have binary releases, the main release post is merged into the [announcement](https://sourceforge.net/p/sevenzip/discussion/45797/thread/b92679e642/) of `v24.05` from  2024-05-15 .

The bugged code was [added](https://github.com/mcmilk/7-Zip/commit/43337567dbfb2e90261c866f3a2eb877fa6595c1#diff-896855d0e24931a930fa2e2a5e6c4a92d3589a70c1f8436d76e0f3c673888624R1311) in 7-zip `24.01`.

Note I'm linking the Github of somebody else, because of further concern is:

7-zip does not have a proper (version control) code repository. It seems to be mainly a one-person project where only release code archives are published.

## p7zip

There is also `p7zip` in nixpkgs; it started as an (old fork of 7-zip to add Linux compat from before `7zz` existed). It was said to be unmainteained for a while. Its version is [v17.05](https://github.com/p7zip-project/p7zip/releases/tag/v17.05) (latest p7zip upstream release) in both [`nixos-24.05`](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/tools/archivers/p7zip/default.nix#L5) and [`master`](https://github.com/NixOS/nixpkgs/blob/8edf06bea5bcbee082df1b7369ff973b91618b8d/pkgs/tools/archivers/p7zip/default.nix#L5C14-L5C19)
Apparently in its `master`, the [p7zip project](https://github.com/p7zip-project/p7zip/) now names itself `p7zip-zstd` (but only in the README, not the repo name), and according to the [README](https://github.com/p7zip-project/p7zip/blob/36f6b7422234c8c48d3eaaa80a0e8ceb1180f081/README.md) now apparently derived from `7zz Version 22.00`. I checked that the `p7zip` in NixOS can indeed unpack `.zstd` archives created by `zstd`.

But `p7zip` is probably not vulnerable because while the official 7-zip `7zz` implements its own zstandard decoder, p7zip instead [uses the official zstandard library](https://github.com/p7zip-project/p7zip/blob/36f6b7422234c8c48d3eaaa80a0e8ceb1180f081/CPP/7zip/Compress/ZstdDecoder.h).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358040
