From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.xnd: fix python311 build with upstream patch
Date: Sat, 18 Nov 2023 17:18:46 +0000
Message-ID: <268058.c1817574988@nixpkgs.nixlore.dev>
In-Reply-To: <268058@nixpkgs.nixlore.dev>
References: <268058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268058#issuecomment-1817574988
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally libraries goes in `lib`, and built-time headers go in `dev`. I'm working on a PR which should fix it. It is intentional that propagated inputs go to `dev`, but this has an effect on the end user trying to make a shell with python packages, since then the `dev` output is not neccesarily fetched. 

UPDATE: #268337
