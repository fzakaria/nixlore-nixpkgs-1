From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: document upkeep process
Date: Wed, 17 Apr 2024 18:42:24 +0000
Message-ID: <298479.c2061976315@nixpkgs.nixlore.dev>
In-Reply-To: <298479@nixpkgs.nixlore.dev>
References: <298479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298479#issuecomment-2061976315
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TLDR: Skip this.

---

Thinking from `unstable` reference (in opposition to `stable` reference):
  - All changes are done to `unstable`. `stable` is a past `unstable`.
  - The K3s package removal happens only at `unstable`. 
  - `unstable` looks to `stable` for knowing the versions that can be removed.
  - `stable` inherits removals from `unstable` at release.
  - Back-porting enables version removal from `unstable` at next release.
  - Back-porting to `stable` is possible but optional, not guaranteed. 
    - `stable` receives back-ports whenever possible.
      - All that merge fine for sure.
      - Manual work for back-porting would be optional and executed by interested contributors.
  - The `stable` set of versions may lag in reference to `unstable`. This does not block updates, only delays version removal from `unstable`.
  - For a smooth **system** (not K3s) upgrade, `unstable` only requires `latest-stable` package version.
  - The version set `stable` has is not important for the upgrade process.

- `unstable` keeps `latest-stable` version + newer versions (that `stable` doesn't have).
- `stable` keeps  `unstable release` versions + (optional) unstable backports.

- Whenever `latest-stable` version equates `latest-unstable` version, `unstable` will have a single K3s package version.
But lagged upkeep requires 2+ versions. See:
  Considering `latest-unstable` as `1.31`:
  - If `latest-stable` is 1.31, `unstable` keeps 1.31 only.
  - If `latest-stable` is 1.30, `unstable` keeps 1.30+1.31.
  - If `latest-stable` is 1.29, `unstable` keeps 1.29+1.30+1.31.
  - If `latest-stable` is 1.28, `unstable` keeps 1.28+1.29+1.30+1.31.

I'll prepare the documentation. Then, we can iterate in the PR.

Other considerations:
- We should recommend users to continuously upgrade K3s. (To be at last available K3s version.)
