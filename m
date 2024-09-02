From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: StayFree
Date: Mon, 02 Sep 2024 14:12:16 +0000
Message-ID: <338978.c2324851068@nixpkgs.nixlore.dev>
In-Reply-To: <338978@nixpkgs.nixlore.dev>
References: <338978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338978#issuecomment-2324851068
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some information for whoever wants to maintain this:

- They provide some release information on `https://github.com/stayfree-app/desktop-releases/releases/download/v${version}/latest-{linux,mac}.yml`. It includes paths for the release files and the relevant SHA512 hashes, which could be used in an update script.
- For Linux, they provide an AppImage and a `.deb` package for x86_64 only. For Darwin, they provide Aarch64 and x86_64 `.dmg`s and `.zip` files with the unpacked `.dmg`.
- List of Linux dependencies from the Debian `control` file:
  ```
  Depends: libgtk-3-0, libnotify4, libnss3, libxss1, libxtst6, xdg-utils, libatspi2.0-0, libuuid1, libsecret-1-0
  Recommends: libappindicator3-1
  ```
  - I imagine we'll also need to bundle `electron` with it too.
- They have a Debian `postInstall` script that uses hardcoded paths to `/usr` and `/opt`, and will need to be rewritten. Might be easier to just use the AppImage.
