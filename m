From: "netthier" <netthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kluctl: 2.22.1 -> 2.25.0
Date: Fri, 03 May 2024 21:40:35 +0000
Message-ID: <280260.c2093799151@nixpkgs.nixlore.dev>
In-Reply-To: <280260@nixpkgs.nixlore.dev>
References: <280260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280260#issuecomment-2093799151
X-GitHub-Login: netthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the reproducibility issues may have been related to my usage of `mktemp` (seems obvious in hindsight...). Removing it seems to result in a consistent vendorHash. I'd appreciate some testing for if this is actually the case and if kluctl works as intended, and I'm also not sure if my `modPostBuild` shenanigans are acceptable, they seem unprecedented in this repo.

I'm also unsure about how exactly `nativeBuildsInputs` and `buildInputs` interact, and whether duplicating libxcrypt-legacy is really necessary.

EDIT: CI seems to be failing with mismatched hashes :(, there's possibly more system-specific info leaking into the go-embed-python library. It seems entirely static on my machine, I could really use some help troubleshooting this. So much for nix solving "works on my machine" :sweat_smile: I'll try building this on a different machine next week and comparing the outputs.
