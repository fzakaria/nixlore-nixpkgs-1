From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "[Backport release-23.05] electron_{22,24}-bin: Mark EOL"
Date: Tue, 24 Oct 2023 21:00:38 +0000
Message-ID: <263231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263231
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#262556

I don't see the value in marking Electron < 25 as EOL when release-23.05 is going to be EOL in less than two months anyways. With #262556 merged packages that are still using an older Electron are now broken and require work to make them build again. I attempted to blindly cherry-pick all the changes to Bitwarden on the master branch to the release-23.05 branch and the build failed leading me to believe that this was just not worth it as it requires extra work for little gain.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/263231
base-commit: 04f431fe64a5ba8ff129cbbbfec489cfe903982c
