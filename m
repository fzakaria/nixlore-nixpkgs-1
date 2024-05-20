From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Standardize on specific JDK Versions
Date: Mon, 20 May 2024 19:28:07 +0000
Message-ID: <313211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313211
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/313216


## Issue description


We currently have several JDK derivations, such as `jdk22`, `jdk20`, and a single generic package `jdk`. However, `jdk` points to version 21, while a dedicated `jdk21` package is missing. This inconsistency can be confusing.

Proposal:

- ~~**Introduce dedicated packages**: Add a `jdk21` top-level package alongside the   existing `jdk` alias, which would continue to point to the latest LTS version.~~
  - Done in https://github.com/NixOS/nixpkgs/pull/258507

- **Enforce specific version references**: Disallow references to `jdk` within other derivations. Instead, require explicit references to specific versions like `jdk17` or `jdk21`. This approach prevents package breakage when the `jdk`  alias is updated to a newer LTS version.

- **Prioritize LTS versions**: When possible, encourage referencing LTS versions.  For example, if a program works with both `jdk17` and `jdk18`, prefer `jdk17`  due to its LTS status.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313211
