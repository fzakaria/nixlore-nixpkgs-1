From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 3.2.6 -> 4.0.2
Date: Thu, 22 May 2025 11:51:39 +0000
Message-ID: <409743.r2860927276@nixpkgs.nixlore.dev>
In-Reply-To: <409743@nixpkgs.nixlore.dev>
References: <409743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409743#pullrequestreview-2860927276
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

A version bump for fluent-bit from 3.2.6 to 4.0.2 to support dynamic linking against libzstd, sqlite, and msgpack, thereby preventing conflicts with multiple libzstd versions. Key changes include:
- Removal of the curl and zlib dependencies.
- Update of the version number and source hash.
- Modification of dependency names in the build inputs (e.g. switching to libnghttp2.dev and adding sqlite.dev).

Comments suppressed due to low confidence (3)
**pkgs/by-name/fl/fluent-bit/package.nix:7**
* Please confirm that removing 'curl' is intentional for the updated build process, and consider adding a comment to document this change if necessary.
```
-  curl,
```
**pkgs/by-name/fl/fluent-bit/package.nix:24**
* Verify that the removal of 'zlib' is fully supported by the new dynamic linking setup, and add a brief note explaining the rationale if it isn’t already documented elsewhere.
```
-  zlib,
```
**pkgs/by-name/fl/fluent-bit/package.nix:75**
* Confirm that the switch to 'libnghttp2.dev' is required with the new version and document the reason for this change if it affects the build process.
```
+      libnghttp2.dev
```
