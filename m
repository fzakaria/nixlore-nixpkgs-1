From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Mon, 19 Feb 2024 18:01:35 +0000
Message-ID: <289593.c1952963881@nixpkgs.nixlore.dev>
In-Reply-To: <289593@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#issuecomment-1952963881
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There also seems to be an unrelated commit ([765a09e](https://github.com/NixOS/nixpkgs/commit/765a09e53257149a7470ecf9cc5b988cecc6860c)) in this branch, was it pushed by accident?

Nope, this is a change following [martinetd's comment](https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1493726108) to overcome the many systemd services which do not use a list for `RuntimeDirectory=` even though they should, to let users or here `systemd-confinement` add their own. Note that it's not removing duplicates though, which is not a problem for `RuntimeDirectory=`-like options, but may be for `ExecStartPre=`-like options. Anyway mixing list and non-list values in a systemd option is currently not supported, so this would not take users by surprise. I'm not sure if it requires a release note or not because it's quite a corner case.
