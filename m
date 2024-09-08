From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/renovate: set service type to simple
Date: Sun, 08 Sep 2024 19:24:45 +0000
Message-ID: <334557.r2288591209@nixpkgs.nixlore.dev>
In-Reply-To: <334557@nixpkgs.nixlore.dev>
References: <334557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334557#pullrequestreview-2288591209
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is just wrong semantically if your service runs for a long time, but is shown as `activating` in systemd.

I think this argument is much more convincing than the one mentioned in the PR description about blocking systemd commands, and I didn't really get the semantics from the diagram, so thanks for explaining.

Also I suppose this is supported by e.g. zfs having setup services be oneshot, but things *vaguely equivalent* to this like scrubbing and replication are simple services. I guess since this is also on a timer, it's not "one" shot, and I've seen people mention that the point of oneshots is to be able to have `RemainAfter=true` to know setup was done.

I think this makes sense to change, how do you feel @NyCodeGHG?
