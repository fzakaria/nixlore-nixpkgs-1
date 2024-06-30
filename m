From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sun, 30 Jun 2024 06:22:13 +0000
Message-ID: <272380.c2198450350@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2198450350
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added lockfile versions (they are independent for mitm-cache and Gradle, but both are currently at 1), made the sandbox preserve `NIXPKGS_ALLOW_*` flags (without that `nix-shell` just failed if the package was nonfree or insecure; the update script does *not* set these flags by itself though - should it?), migrated the hashes to SRI hashes, and fixed the remaining ~5 build issues (unless I somehow introduced new issues while rebasing). I've only built everything on x86_64-linux though.

@wentasah in case of fastddsgen I've added the following to the `gradle.updateDeps` call:

```nix
postBuild = ''
  cd thirdparty/idl-parser
  # fix "Task 'submodulesUpdate' not found"
  gradleFlags=
  gradle nixDownloadDeps
'';
```
