From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer: 1.3.1 -> 1.3.2
Date: Tue, 28 May 2024 20:49:44 +0000
Message-ID: <315423.c2136081520@nixpkgs.nixlore.dev>
In-Reply-To: <315423@nixpkgs.nixlore.dev>
References: <315423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315423#issuecomment-2136081520
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2024-3727 affects `apptainer` on Nixpkgs 23.11 (Apptainer 1.2.5), as the latter [uses](https://github.com/apptainer/apptainer/blob/v1.2.5/go.mod#L20) an affected version (5.25.0) of go module `github.com/containers/image/v5 `.

> Backport failed for release-23.11, because it was unable to cherry-pick the commit(s).

Quite a few non-trivial changes are applied to `apptainer` and `singularity` packages between Nixpkgs 23.11 and 24.05. Automatic backport by cherry-picking is expected to fail.

> Please cherry-pick the changes locally and resolve any conflicts.

Instead of cherry-picking, it makes more sense to do a version bump manually based on `release-23.11` and pick changes necessary for the update from the `master` branch.
