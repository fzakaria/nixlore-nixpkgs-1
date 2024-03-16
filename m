From: "vbrandl" <vbrandl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psst: unstable-2024-03-04 -> unstable-2024-03-19
Date: Sat, 16 Mar 2024 13:41:01 +0000
Message-ID: <295215.c2001990514@nixpkgs.nixlore.dev>
In-Reply-To: <295215@nixpkgs.nixlore.dev>
References: <295215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295215#issuecomment-2001990514
X-GitHub-Login: vbrandl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambroisie, since you wrote the relevant parts of [./pkgs/applications/audio/psst/update.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/psst/update.sh):

`version="unstable-$(date +%F)"` will always be updated when the script is run, even if the latest rev did not change. I see two possible solutions to this: either set `version` to the commit date of the last rev, or simply don't update, if the rev did not change. I'm not sure which solution is better but the current state is kinda broken.

Update: I just found [this comment](https://github.com/NixOS/nixpkgs/pull/151479#discussion_r817549368) from my initial commit for psst:

> `unstable-XXXX-XX-XX` and replace XXXX-XX-XX with the date of the commit.

So I guess `update.sh` should use the date of the last commit.
