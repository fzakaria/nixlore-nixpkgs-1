From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mixRelease fails when cross compiling under QEMU
Date: Sun, 16 Mar 2025 20:56:13 +0000
Message-ID: <390192.c2727642721@nixpkgs.nixlore.dev>
In-Reply-To: <390192@nixpkgs.nixlore.dev>
References: <390192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390192#issuecomment-2727642721
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs has no idea what host a build is going to take place on. During evaluation, there's no way to tell if you're going to be building on a 128 core arm64 server, an x86 PC with emulation enabled, or a raspberry pi. The evaluator doesn't know nor care about this information. And it shouldn't, because there's a hard logical separation between evaluation and build time.

Detection would have to be at build time, and even that would be considered impure behavior and therefore pretty undesirable, unless the output would be identical.

Typically the way hardware requirements are handled is by adding things to the `requiredSystemFeatures` derivation attribute, which tells nix the derivation can only be built on systems with that feature in their `system-features` field in `nix.conf`.
