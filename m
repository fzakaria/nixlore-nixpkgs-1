From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [24.11] libblake3: 1.5.5 -> 1.7.0
Date: Mon, 24 Mar 2025 19:43:40 +0000
Message-ID: <391418.c2749221818@nixpkgs.nixlore.dev>
In-Reply-To: <391418@nixpkgs.nixlore.dev>
References: <391418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391418#issuecomment-2749221818
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther Thanks for merging these.

I don't have an `x86_64-darwin` system to test with unfortunately but did some investigation.

The `x86_64-darwin` system seems to be compiling with a macOS SDK that is too old based on the error:

```
/nix/store/kllykddp7hb8lcy24nf5mbg54a937qn0-tbb-2022.0.0-dev/include/oneapi/tbb/detail/_task.h:285:13: error: aligned deallocation function of type 'void (void *, std::align_val_t) noexcept' is only available on macOS 10.13 or newer
```

I think the minimum macOS available for `aarch64` is `11.00` so it not being an issue there would make sense.

The fix seems like it would be related to this PR: https://github.com/NixOS/nixpkgs/pull/346043

There they mention this:

> This PR adds a new SDK pattern for Darwin that provides a single SDK package for each version. A default SDK is provided as an `extraBuildInput` in the Darwin stdenv. To use a newer SDK version, add it as a `buildInput`. A hook is used to pick which SDK of those available is used (currently always the newest); and it is possible to have a different SDK for build, for host, and for target platforms. Most importantly, it is never possible to have more than one SDK active. Weird errors due to semicolons or other punctuation should be a thing of the past.

I think the solution then would be to make this change:

```
buildInputs = lib.optionals useTBB [ tbb_2022_0 ]
  ++ lib.optional stdenv.hostPlatform.isDarwin apple-sdk_11
```

If that fixes it I can submit another PR (although not sure how I should format that since it's not a backport technically) or maybe you can just submit a quick follow up?
