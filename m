From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/fwupd: Fix fwupd-refresh service
Date: Fri, 10 Nov 2023 05:59:22 +0000
Message-ID: <266598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266598
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

I'm running into this issue (though the error isn't visible unless you do `StandardError = "inherit"` for the `fwupd-refresh` service, which I'm also adding in this PR):

    fwupdmgr[439074]: Failed to connect to daemon: The connection is closed

This PR fixes this by creating a persistent user for fwupd, getting rid of the DynamicUser which was just recently introduced by @peterhoeg in https://github.com/NixOS/nixpkgs/commit/dde6a4f397532bbd01b346466ea751e7c3cd9d06

@GaetanLepage also ran into this, see https://github.com/NixOS/nixpkgs/pull/261993#issuecomment-1801845171 for more context

## Things done
- [x] Tested on my x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/266598
base-commit: f3565a2c088883636f198550eac349ed82c6a2b3
