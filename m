From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Include Haskell packages documentation only if documentation.doc.enable is set
Date: Mon, 03 Jun 2024 00:06:58 +0000
Message-ID: <316768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316768
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the description of the `documentation.doc.enable` option, I would have expected that setting it to `false` inhibits the installation of most docs.

However, `ghcWithPackages` seems to unconditionally pull documentation in (almost 700 MiB on my system).

I believe the culprit is `installDocumentation ? true` at https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/with-packages-wrapper.nix#L8. I'd be happy to contribute a pull request but would require some guidance.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316768
