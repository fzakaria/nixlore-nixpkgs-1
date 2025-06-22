From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] gopls: 0.18.1 -> 0.19.1
Date: Sun, 22 Jun 2025 03:20:02 +0000
Message-ID: <418541.c2993906275@nixpkgs.nixlore.dev>
In-Reply-To: <418541@nixpkgs.nixlore.dev>
References: <418541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418541#issuecomment-2993906275
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This does not seem to build on any platform.

Commit 32a9c6ed447718466aacb62533c1732a92750db9 (the bump from 0.18.1 to 0.19.0, which was not backported because that version is buggy, see https://github.com/NixOS/nixpkgs/pull/417870#issuecomment-2990625736) removed `internal/analysis/gofix/cmd/gofix` from `subPackages` because `gofix` moved to gotools. That change is not included in this backport, presumably causing the build failure (`stat /build/source/gopls/internal/analysis/gofix/cmd/gofix: directory not found`).

(A newer gotools including `gofix` was already backported to 25.05 so removing `gofix` from the gopls package on stable should be ok, see also #417838)
