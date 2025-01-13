From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] code-cursor: add aarch64-linux
Date: Mon, 13 Jan 2025 19:49:40 +0000
Message-ID: <373536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373536
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Changes

1. Added aarch64-linux to supported platforms
2. Altered `update.sh` to collect new platform
3. Refactored the AppImage packaging step into a function
4. Refactored the AppImage install step into a function

This will facilitate adding Darwin in #373494 

## Tests

1. Confirmed update.sh works for both linux platforms
2. Confirmed that x86_64-linux builds the same binary as before the change

## For reviewers

1. Please confirm that aarch64-linux builds. Note: This is an unfree package.
2. The unusual structure (defining the input source to the derivation and the install phase in the upper `let` block) is so we can add Darwin installation easily. Darwin uses a different file format (.dmg disk images) and will need its own repack and install phases. We can assign these conditionally to `src` and `installPhase` based on platform class.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/373536
base-commit: 5d19bc443c456b03949caa7638a6ad7b62d196af
