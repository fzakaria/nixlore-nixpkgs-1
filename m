From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Sun, 01 Sep 2024 00:59:11 +0000
Message-ID: <328544.c2323096421@nixpkgs.nixlore.dev>
In-Reply-To: <328544@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#issuecomment-2323096421
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed two things:

1. `name` from `package.json` can contain special characters like `/`, so the output of `yarn pack` now goes to a fixed path in `$TMPDIR`.
2. `yarn pack` does not work at all with `bundleDependencies`, from what I gather this feature was useful before lockfiles where a thing, we are providing all dependencies according to `yarn.lock`, so we can just ignore it by temporarily removing them from `package.json`
