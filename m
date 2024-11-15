From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/teleport: add required utils to path
Date: Fri, 15 Nov 2024 08:42:28 +0000
Message-ID: <332810.c2478244946@nixpkgs.nixlore.dev>
In-Reply-To: <332810@nixpkgs.nixlore.dev>
References: <332810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332810#issuecomment-2478244946
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

has this been tested, or is it a speculative fix? putting `sudo` and `shadow` on PATH is suspicious because most functionality of those packages require them to be set-uid, but the /nix/store paths for those packages won't be set-uid.

if `teleport` needs these to be set-uid, that could be done by using the `security.wrappers` options (or just `programs.sudo`, etc, which sit atop that) and adding `/run/wrappers/bin` -- where the set-uid versions of these packages are installed -- to PATH.
