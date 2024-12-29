From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] music-player: set broken on Darwin
Date: Sun, 29 Dec 2024 11:26:32 +0000
Message-ID: <368209.c2564693346@nixpkgs.nixlore.dev>
In-Reply-To: <368209@nixpkgs.nixlore.dev>
References: <368209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368209#issuecomment-2564693346
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My impression of the coreaudio-sys thread is that it's not broken, it just requires a correctly configured toolchain and macOS SDK.
The crate's `build.rs` script tries to look up the SDK path like so: https://github.com/RustAudio/coreaudio-sys/blob/master/build.rs#L3

The Nix derivation could set that env var to point to `apple-sdk` Nix package.
