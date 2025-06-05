From: "gi0baro" <gi0baro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.granian: don't force a custom allocator
Date: Thu, 05 Jun 2025 20:56:25 +0000
Message-ID: <414234.c2946212995@nixpkgs.nixlore.dev>
In-Reply-To: <414234@nixpkgs.nixlore.dev>
References: <414234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414234#issuecomment-2946212995
X-GitHub-Login: gi0baro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, not sure why the patch for disabling the initial tls exec was applied on `aarch64` target only, given the original cfg does that also on `x86`: https://github.com/emmett-framework/granian/blob/master/Cargo.toml#L60
On `aarch64` the page size patch should be done in addition (https://github.com/emmett-framework/granian/blob/master/.github/workflows/release.yml#L112-L115).

Anyways, if the build process is too painful for nix, in 2.4 I can gate also `jemalloc` behind a feature cfg, in the same way we already do for `mimalloc`, so that you should be fine without patching anything?

(your patch here also drop mimalloc, but unless you explicitly set the feature cfg in the build process that won't be picked up)
