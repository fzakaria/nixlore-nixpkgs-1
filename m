From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoTarball: drop
Date: Sat, 29 Mar 2025 17:14:19 +0000
Message-ID: <394012.c2763798500@nixpkgs.nixlore.dev>
In-Reply-To: <394012@nixpkgs.nixlore.dev>
References: <394012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394012#issuecomment-2763798500
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: this comment has a mistake where it assumes the hashes also get invalidated for fetchCargoTarball. In reality, they would not be invalidated, though an eval-warning would still be present.

In this message I will try to summarize the two possible ways to move forward.
If I got something wrong, please correct me.

Let's suppose we don't merge this PR:

Then we will have a cycle when not doing a `useFetchCargoVendor = true` will lead to an eval-time warning.
For nixpkgs this makes a PR forgetting to add it ineligible for a merge (at least as far as the CI is concerned). So essentially, people are forced to add it, so it's essentially just cruft.

For out of tree this means people will get an eval warning and a FOD hash mismatch error.
They either switch over to `fetchCargoVendor` and regen the hash, as instructed in the warning, OR they ignore the warning, (they need to regen the hash anyways), but will get the warning every time the package is evaled. The user will eventually set `useFetchCargoVendor = true` to get rid of the warning, unless they require a feature of `fetchCargoTarball` that neither `importCargoLock` or `fetchCargoVendor` implement. If they are missing a feature, they'll ideally open an issue.

This option is safer.

The deprecation process might look something like this:
- 25.05 - warn on `useFetchCargoVendor = true` not being added.
- 25.11 - make `useFetchCargoVendor` always warn that it is no longer necessary
- 26.05 - no more warnings

---

Let's suppose we merge this PR:

Assuming we merge before the `25.05` branchoff, we will have to keep `useFetchCargoVendor = true` in our packages until `24.11` goes out of support so that we can backport the changes.
After that we will have a nice nixpkgs cycle where no extra cruft is needed.

For out of tree this means that people will get a FOD hash mismatch error if they weren't using `useFetchCargoVendor = true` before. Cache invalidation is not a problem: the FODs associated with the old hash will not be reused if they don't manually invalidate the hash because the name of the FODs is different between `fetchCargoTarball` and `fetchCargoVendor`.
This means out of tree users will be forced over to `fetchCargoVendor`.
If we're worried about people not knowing the reason behind the hash mismatch, we may insert an output message at the end of all `fetchCargoVendor` FODs mentioning something about "if you get a hash mismatch here after moving to 25.05, it is because we migrated to a new fetcher".

This option is a more radical choice. After (hopefully) short term problems, the rest of the cycle will be able to move forward without cruft.

The deprecation process might look something like this:
- 25.05 - error on `useFetchCargoVendor = false` being explicitly set (it's true by default if unset)
- 25.11 - warn on `useFetchCargoVendor` still being set`
- 26.05 - no more warnings
