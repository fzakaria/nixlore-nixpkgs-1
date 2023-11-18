From: "hexclover" <hexclover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set pname, version and name correctly in buildFHSEnvBubblewrap
Date: Sat, 18 Nov 2023 11:20:12 +0000
Message-ID: <262506.c1817481064@nixpkgs.nixlore.dev>
In-Reply-To: <262506@nixpkgs.nixlore.dev>
References: <262506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262506#issuecomment-1817481064
X-GitHub-Login: hexclover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Broke several packages in what way?

I thought you meant to have `wrapType2` to accept **only** the `pname` + `version` combination, so the initial attempt caused build failures for packages that pass `name` to this function.

> I'd expect this change to be backwards-compatible; allowing both the old `name` pattern and the `pname` + `version` pattern.

Can you elaborate on what `wrapType2` should behave like when `name` instead of `pname` + `version` is used to called it?

- **Basic requirement**: When `pname` + `version` are passed as arguments, `wrapType2` relays them to `buildFHSEnvBubblewrap` as is.
- **Option 1**: When the legacy `name` is used instead, `wrapType2` also passes `name` to `buildFHS...` instead.
  - This does not fix the incorrect `pname` issue, because some existing packages (e.g. the ones the initial attempt broke) pass `${pname}-${version}` as `name`. We still have to either:
    - **Option 1a**: Modify `buildFHSEnvBubblewrap` to parse `name` into `pname` + `version`, which this PR already does, and/or
    - **Option 1b**: Migrate these packages to use `pname` + `version` (there are more than 20).
- **Option 2**: Always pass `pname` + `version` to `buildFHS...`. This requires parsing `name` into `pname` + `version` in `wrapType2`.
  - IMHO this sounds like duplicating the changes made here to `buildFHSEnvBubblewrap`, and it's unclear to me why modifying `wrapType2` might be superior (since `buildFHSEnvBubblewrap` is a more "low-level" API, fixing it may benefit other interfaces that depend on it, although I am not aware of any).

Or we can use

- **Option 3**: Modify `buildFHS...` to produce a derivation that has attribute `name` instead of `pname` and `version` when `name` is used. This may eliminate the "double indirection".
