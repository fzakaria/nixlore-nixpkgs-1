From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: 3.0.10.1567 -> 4.0.0.748
Date: Tue, 09 Jan 2024 11:48:57 +0000
Message-ID: <278050.c1882927337@nixpkgs.nixlore.dev>
In-Reply-To: <278050@nixpkgs.nixlore.dev>
References: <278050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278050#issuecomment-1882927337
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Maybe? It's probably not for me to say, as a somewhat casual maintainer. It sounds reasonable but I am unfamiliar with the processes, conventions and logistics needed to make it happen.

In general, as long as the change is [acceptable for releases (as in CONTRIBUTING.md)](https://github.com/NixOS/nixpkgs/blob/23.11/CONTRIBUTING.md#changes-acceptable-for-releases), tagging the PR with [backport release-YY.MM label](https://github.com/NixOS/nixpkgs/labels?q=backport) is enough, and the bot then creates backport PR (that is merged separately). In this case, adding `sonarr_4` package while keeping v3 as `sonarr` (and potentially `sonarr_3`) wouldn’t be a breaking change.

---

Regarding source build, I took some time to implement fixes for `buildDotnetModule` and I don’t think we can reasonably backport those, and I wouldn’t feel comfortable backporting a package with workarounds (or a package that can’t be cross-compiled). See also https://github.com/NixOS/nixpkgs/compare/staging...tie:nixpkgs:sonarr-v4
