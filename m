From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: add missing env variables for build scripts
Date: Mon, 28 Apr 2025 19:46:14 +0000
Message-ID: <401965.c2836340403@nixpkgs.nixlore.dev>
In-Reply-To: <401965@nixpkgs.nixlore.dev>
References: <401965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401965#issuecomment-2836340403
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't following Cargo's documented behaviour, which is [here](https://doc.rust-lang.org/cargo/reference/build-scripts.html#the-links-manifest-key). The fix will need buildRustCrate to return these variables set by the build script, then whatever upper layer is driving buildRustCrate (e.g., crate2nix) to plumb those back in to the relevant buildRustCrate invocations.

Edit: Sorry, I got confused. Now that I think I actually understand the data flow, I see that the wiring up is already happening and the code looks good.
