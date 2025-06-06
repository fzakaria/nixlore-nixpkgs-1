From: "gi0baro" <gi0baro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.granian: don't force a custom allocator
Date: Fri, 06 Jun 2025 10:24:20 +0000
Message-ID: <414234.c2948807063@nixpkgs.nixlore.dev>
In-Reply-To: <414234@nixpkgs.nixlore.dev>
References: <414234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414234#issuecomment-2948807063
X-GitHub-Login: gi0baro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem isn't the build process, it's that Granian simply crashes if something uses the system allocator, then gets jemalloc'd.

As I said
> Also, not sure why the patch for disabling the initial tls exec was applied on aarch64 target only, given the original cfg does that also on x86: https://github.com/emmett-framework/granian/blob/master/Cargo.toml#L60

So I think you're not looking at the root cause for this, but rather trying to solve a side effect. IMHO the change @pbsds proposed actually tackle the real issue here.
On aarch64 the only thing left at that point is to set the correct page size, as I stated few lines above:
> On aarch64 the page size patch should be done in addition (https://github.com/emmett-framework/granian/blob/master/.github/workflows/release.yml#L112-L115).

When you launch whatever application with Granian, Granian itself is the entry point, thus having whatever allocator on its side should be perfectly fine.

If you just don't want to deal with it, again, the only thing I can do to simplify downstream management is to gate the jemalloc thing behind a feature in 2.4. but for 2.3, correctly configuring jemalloc should just work.
