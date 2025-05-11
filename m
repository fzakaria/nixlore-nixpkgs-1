From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/manual-nixpkgs: fix nixdoc path
Date: Sun, 11 May 2025 11:52:19 +0000
Message-ID: <406150.c2869785688@nixpkgs.nixlore.dev>
In-Reply-To: <406150@nixpkgs.nixlore.dev>
References: <406150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406150#issuecomment-2869785688
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Git push to origin failed for release-24.11 with exitcode 1

The backport action currently fails consistently for CI related things. The log shows this:

```
git push --set-upstream origin backport-406150-to-release-24.11
To https://github.com/NixOS/nixpkgs
 ! [remote rejected]     backport-406150-to-release-24.11 -> backport-406150-to-release-24.11 (refusing to allow a GitHub App to create or update workflow `.github/workflows/manual-nixpkgs-v2.yml` without `workflows` permission)
error: failed to push some refs to 'https://github.com/NixOS/nixpkgs'
Git push to origin failed for release-24.11 with exitcode 1
```

This is odd. It seems to have come out of nowhere.
