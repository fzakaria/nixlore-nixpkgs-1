From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] networking: Update fqdnOrHostName logic to handle empty hostName
Date: Wed, 20 Nov 2024 20:08:25 +0000
Message-ID: <357647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357647
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation for this change

The current logic for `networking.fqdnOrHostName` does not account for cases where `hostName` is an empty string. This can lead to unexpected behavior in configurations where `hostName` is not set. This change updates the logic to handle empty `hostName` values appropriately.

#### Things done

- [x] Updated the logic in `networking.fqdnOrHostName` to check if `hostName` is an empty string.
- [x] Adjusted the `defaultText` to reflect the new logic.
- [x] Tested the changes to ensure correct behavior when `hostName` is empty or `domain` is unset.

#### Testing

- [x] Built on platform(s):
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested compilation of all packages that depend on this change.
- [x] Tested execution of all binary files (usually in `./result/bin/`).
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after).
- [x] Ensured that relevant documentation is up to date.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/357647
base-commit: 6c50ca762454a735746cc30b88ec542b71077865
