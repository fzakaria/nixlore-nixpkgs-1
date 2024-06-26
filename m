From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildNpmPackage should allow option for disabling workspace wrapper creation
Date: Wed, 26 Jun 2024 02:00:50 +0000
Message-ID: <322545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322545
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While moving neovim node-client out of `nodePackages` I ran into an issue where passing `npmWorkspace` to `buildNpmPackage` creates a wrapper around `cli.js` as the output binary, which that isn't wanted/needed. Details can be found in the comments here https://github.com/NixOS/nixpkgs/pull/317333/

From discussing with @lilyinstarlight on matrix, the suggested solution was to either add a new option to not create a wrapper or perhaps use a different type of wrapper.

In the meantime, `buildNpmPackage` users will need to use a `postInstall` hook to clobber the wrapper as needed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322545
