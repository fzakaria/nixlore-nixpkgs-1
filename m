From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] antora-lunr-extension: init at 1.0.0-alpha.8
Date: Tue, 08 Oct 2024 14:45:36 +0000
Message-ID: <332341.c2400060157@nixpkgs.nixlore.dev>
In-Reply-To: <332341@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341#issuecomment-2400060157
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @philiptaron, how should we resolve this?

Let's take a look at what [the script](https://github.com/NixOS/nixpkgs/blob/9e709603b4f7437c51586b9bd7c69ad905299f14/pkgs/build-support/fetchgit/deterministic-git#L8-L45) is doing for us.

1. Removing files that contain timestamps or otherwise have non-deterministic properties.
> https://github.com/NixOS/nixpkgs/blob/9e709603b4f7437c51586b9bd7c69ad905299f14/pkgs/build-support/fetchgit/deterministic-git#L16-L19

2. Removing all remote branches.
> https://github.com/NixOS/nixpkgs/blob/9e709603b4f7437c51586b9bd7c69ad905299f14/pkgs/build-support/fetchgit/deterministic-git#L21-L24

3. Removing tags not reachable from HEAD. If we're exactly on a tag, don't delete it.
> https://github.com/NixOS/nixpkgs/blob/9e709603b4f7437c51586b9bd7c69ad905299f14/pkgs/build-support/fetchgit/deterministic-git#L28-L33

4. Do a full repack single-threaded
> https://github.com/NixOS/nixpkgs/blob/9e709603b4f7437c51586b9bd7c69ad905299f14/pkgs/build-support/fetchgit/deterministic-git#L36-L38

5. Garbage collect unreferenced objects.
> https://github.com/NixOS/nixpkgs/blob/9e709603b4f7437c51586b9bd7c69ad905299f14/pkgs/build-support/fetchgit/deterministic-git#L43

#### We don't need any of that; the repository is empty.

So we can resolve it by deleting the line and blaming me for picking an example that wasn't what was needed in this case.
