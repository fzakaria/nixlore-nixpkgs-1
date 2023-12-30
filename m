From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zitadel: fix incorrect hash for build
Date: Sat, 30 Dec 2023 03:09:59 +0000
Message-ID: <277136.c1872437460@nixpkgs.nixlore.dev>
In-Reply-To: <277136@nixpkgs.nixlore.dev>
References: <277136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277136#issuecomment-1872437460
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've figured out what the source of hash differences was in this case - the console portion uses Buf's [remote plugins](https://buf.build/docs/bsr/remote-plugins/usage), which likely cause differences in the generated code whenever those change. I've opened a new PR (#277643) with a patch to use local plugins instead, so we don't run into this issue again.
