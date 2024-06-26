From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Attempting to build an npm package with no dependencies panics
Date: Wed, 26 Jun 2024 18:33:29 +0000
Message-ID: <322713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322713
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cause is a bare unwrap here.

https://github.com/NixOS/nixpkgs/blob/efdfa300eeb8b1bc21dad55a845a673821f903da/pkgs/build-support/node/fetch-npm-deps/src/main.rs#L53

Discovered in attempting to package [ogatak](https://github.com/rooklift/ogatak/blob/v2.0.7/src/package.json), ([lock](https://github.com/rooklift/ogatak/blob/v2.0.7/src/package-lock.json))

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322713
