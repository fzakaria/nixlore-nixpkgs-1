From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limo: 1.0.11 > 1.1
Date: Fri, 24 Jan 2025 14:09:03 +0000
Message-ID: <376325.rc1928735115@nixpkgs.nixlore.dev>
In-Reply-To: <376325.rc1928686158@nixpkgs.nixlore.dev>
References: <376325@nixpkgs.nixlore.dev> <376325.rc1928686158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376325#discussion_r1928735115
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limo/package.nix b/pkgs/by-name/li/limo/package.nix

Seems to be related to `withUnrar`. The variable is used when `withUnrar = true` but is ignored when `withUnrar = false`.

The correct change would be to move the line into an `optionals withUnrar` list.

---

> IDK if it's related to this bump, or a prior issue...

Seems this _is_ a prior issue then.
