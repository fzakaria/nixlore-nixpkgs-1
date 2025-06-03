From: "brandishcode" <brandishcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: use unstable version instead of 1.9.4 (broken build)
Date: Tue, 03 Jun 2025 01:28:57 +0000
Message-ID: <410796.c2933057188@nixpkgs.nixlore.dev>
In-Reply-To: <410796@nixpkgs.nixlore.dev>
References: <410796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410796#issuecomment-2933057188
X-GitHub-Login: brandishcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toonn

The way it fetches version is using the `git-describe` command.

Based on https://git-scm.com/docs/git-describe, this command finds the most recent tag that is reachable from a commit. Which in this case `1.9.3`.

```bash
      getLatestVersion() {
          git describe --tags --abbrev=0 --match "''${tag_format}" 2> /dev/null || true
      }
```
