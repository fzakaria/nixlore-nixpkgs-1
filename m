From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] common-updater-scripts: add allowedVersions parameter
Date: Tue, 25 Jun 2024 22:46:10 +0000
Message-ID: <322284.c2190124407@nixpkgs.nixlore.dev>
In-Reply-To: <322284@nixpkgs.nixlore.dev>
References: <322284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322284#issuecomment-2190124407
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, huh. I just noticed `directoryListingUpdater` has `extraRegex` which possibly does the same thing, but in Python? Should we deprecate that? Or should I use `extraRegex` as the name of this thing instead?

It uses the [Beautiful Soup python library](https://pypi.org/project/beautifulsoup4/) to easy scraping information from the web page.

The parameter `extraRegex` was added in https://github.com/NixOS/nixpkgs/pull/206398. It is used only in 4 packages in nixpkgs:

- https://github.com/NixOS/nixpkgs/blob/630d11536201e36502eb89ffa13d9256c2fe99ef/pkgs/applications/misc/eaglemode/default.nix#L61
- https://github.com/NixOS/nixpkgs/blob/d42c8a87674fc1b74975260587efc7266d7cdfcd/pkgs/by-name/lt/ltris/package.nix#L28
- https://github.com/NixOS/nixpkgs/blob/cf6ffffdb145e34593485121609f8a17cc5a884b/pkgs/by-name/lb/lbreakouthd/package.nix#L32
- https://github.com/NixOS/nixpkgs/blob/1dffcb5db1225624677bad74496de09507f6b34f/pkgs/by-name/lp/lpairs2/package.nix#L30

I think `extraRegex` can be deprecated in favor of `allowedVersions`.

@chuangzhu @ehmry @AndersonTorres What do you think about it?
