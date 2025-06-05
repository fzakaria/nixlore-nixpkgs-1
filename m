From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: Restrict canExecute on Darwin to the same darwinPlatform
Date: Thu, 05 Jun 2025 15:57:39 +0000
Message-ID: <414268.r2900898357@nixpkgs.nixlore.dev>
In-Reply-To: <414268@nixpkgs.nixlore.dev>
References: <414268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414268#pullrequestreview-2900898357
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR adds a restriction for Darwin platforms by ensuring that binaries are only executed when the final and platform definitions match on the Darwin-specific attribute.
- Added an additional conditional check to compare darwinPlatform values when final.isDarwin is true
- This change prevents mismatches where binaries built for a different Darwin configuration might be erroneously executed

Comments suppressed due to low confidence (1)
**lib/systems/default.nix:114**
* Consider adding an inline comment to explain the use of the '->' operator for the Darwin check (i.e., that it represents logical implication to ensure that when final.isDarwin is true, the darwinPlatform values must match).
```
&& (final.isDarwin -> (final.darwinPlatform == platform.darwinPlatform));
```
