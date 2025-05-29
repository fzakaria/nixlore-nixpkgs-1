From: "Technius" <Technius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Emscripten: node_modules fix, cache location fix.
Date: Thu, 29 May 2025 19:11:18 +0000
Message-ID: <411979.c2920334754@nixpkgs.nixlore.dev>
In-Reply-To: <411979@nixpkgs.nixlore.dev>
References: <411979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411979#issuecomment-2920334754
X-GitHub-Login: Technius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a followup from #411251, @Technius these are related but not duplicative, right? This deals with an edge case to make EM_CACHE readable, whereas your PR is about the stdenv? Both appear fine to me but I want to make sure that the changes in #411251 wouldn't remove the need for the EM_CACHE changes here.

Yes, both PRs are needed. #411251 is not about the stdenv; rather, it includes an upstream (emscripten) patch for the EM_CACHE permission issue, so the `cp` and `chmod` in `locate_cache.sh` should no longer be necessary. However, we still need to set EM_CACHE so emscripten does not write to the nix store.

Edit: for clarity
