From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: osu-lazer fails to build with removed dependencies by fetch-deps
Date: Thu, 19 Dec 2024 15:10:28 +0000
Message-ID: <366554.c2554525777@nixpkgs.nixlore.dev>
In-Reply-To: <366554@nixpkgs.nixlore.dev>
References: <366554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366554#issuecomment-2554525777
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, found the issue, it was on https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1872944100 where I failed to properly validate the re-generated lockfiles.

It seems tools showing up on lockfiles depended on the old behavior of the `jq -r 'if has("source") then .source else "" end'` returning `null` and now the new behavior is to return `""`, which makes so that tools are ignored.

Maybe we should look into if this check is really necessary. @corngood any opinions?
