From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix build on Darwin with sandbox enabled
Date: Sat, 25 Jan 2025 11:00:20 +0000
Message-ID: <320374.c2613927739@nixpkgs.nixlore.dev>
In-Reply-To: <320374@nixpkgs.nixlore.dev>
References: <320374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320374#issuecomment-2613927739
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just want to mention that it looks like this PR did effectively nothing, as this is the default in the darwin sandbox: https://github.com/NixOS/nix/blob/85a3071fc9ec42c9f50ec302a3d8f0e21de5ffda/src/libstore/unix/build/sandbox-defaults.sb#L39-L42

(added eight years ago in https://github.com/NixOS/nix/commit/c96e8cd097ce0d181467fddd92acad4341ca566a)

Edit: sorry, only halfway true, as `/System/Library/CoreServices/.SystemVersionPlatform.plist` isn't included in the defaults!

Edit 2: after going through https://github.com/ziglang/zig/blob/8ba3812eeedec643dd045e0fecb8a6697f6253db/lib/std/zig/system/darwin/macos.zig#L11-L74 it seems that the dot prefixed file would never be accessed today, so the changes from this PR likely aren't needed after all (but maybe were before the change of the minimum supported macOS version and default SDK?)
