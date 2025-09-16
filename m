From: "timoteuszelle" <timoteuszelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stack-client: init at 5.3.1
Date: Tue, 16 Sep 2025 20:09:24 +0000
Message-ID: <381572.c3300194273@nixpkgs.nixlore.dev>
In-Reply-To: <381572@nixpkgs.nixlore.dev>
References: <381572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381572#issuecomment-3300194273
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is better to submit using the email address associated with your GitHub account. Names like NixOS User are not good, it is better to use your GitHub username. Adding maintainers and adding maintainers for other packages should not be done in the same commit. Keep the commit history clean and do not introduce "Merge branch 'NixOS:master' into stack-client-package"

Thanks for the review. I’ve reverted unrelated edits and split commits as requested.
Changes:
•  Package moved to by-name: pkgs/by-name/st/stack-client/package.nix
•  Version pinned to v5.3.1-20240731 with fixed-output hash; sourceRoot = "client"
•  Reuse existing deps (qt6, extra-cmake-modules, qtkeychain, sqlite, zlib, libsecret, libre-graph-api-cpp-qt-client, kdsingleapplication)
•  Updater and tests disabled at configure-time
•  meta: mainProgram = "stack", license = GPL-2.0-or-later, platforms.linux
•  Maintainer entry added (timoteuszelle) in a separate commit
libre-graph-api-cpp-qt-client is unchanged now. Commits are authored with my GitHub identity and history is linear (no merges). It builds locally:
•  nix build .#stack-client
•  ./result/bin/stack --version
