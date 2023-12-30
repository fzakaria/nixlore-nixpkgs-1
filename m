From: "Eisfunke" <Eisfunke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mastodon package will break on next release due to change to yarn lockfile v2
Date: Sat, 30 Dec 2023 09:48:52 +0000
Message-ID: <277697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277697
X-GitHub-Login: Eisfunke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Mastodon now uses yarn lockfile v2 on the `main` branch (see [here](https://github.com/mastodon/mastodon/blob/main/yarn.lock)). The current release 4.2.3 still uses a v1 lockfile (see [here](https://github.com/mastodon/mastodon/blob/v4.2.3/yarn.lock)).

v2 lockfiles aren't supported yet by `fetchYarnDeps`, which is [used in the Mastodon package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/mastodon/default.nix), see issue #254369.

So, on the next release, which will probably distribute the new v2 lockfile, the package including its [update script](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/mastodon/update.sh) (it uses prefetch-yarn-deps which doesn't support the new lockfiles either) will break.

I noticed this because I use a copy of the package on glitch-soc, which doesn't have releases and also started to use the new lockfiles, therefore I couldn't update.

I thought I should open an issue to give a heads-up, so we won't be hit unexpectedly on the next release.

### Notify maintainers

@happy-river 
@erictapen 
@Izorkin 
@ghuntley 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277697
