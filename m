From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua,uiua-unstable: useFetchCargoVendor
Date: Sat, 25 Jan 2025 07:14:13 +0000
Message-ID: <376519.c2613820968@nixpkgs.nixlore.dev>
In-Reply-To: <376519@nixpkgs.nixlore.dev>
References: <376519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376519#issuecomment-2613820968
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also seen useFetchCargoVendor being slower.  However, we are under time pressure here.  Either we break FODs (violating a Nix invariant and thus having a very long tail of people discovering their FODs are broken far into the future when they happen to build them uncached), or we delay updating Rust.  Both of these would be significantly more disruptive than the FOD build being slower.  I'd be thrilled if somebody looked into why it was slower, but my focus is on getting the conversion done before the start of the next staging cycle so that we don't have to revert the next update.  2000 packages have already been converted on staging, but there is lots more work still to do to avoid being stuck unable to update Rust indefinitely.
