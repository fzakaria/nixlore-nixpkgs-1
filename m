From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-source: copy node_headers.tar to new 'header' output
Date: Mon, 06 Jan 2025 14:10:18 +0000
Message-ID: <371189.c2573190491@nixpkgs.nixlore.dev>
In-Reply-To: <371189@nixpkgs.nixlore.dev>
References: <371189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371189#issuecomment-2573190491
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is an intermediate node_headers directory (out/Release/gen/node_headers) which we could tar manually (and in a reproducible way).

Another solution would be to just to keep it unpacked, though in that case we'd have to also do that for electron-bin.

If we did unpack it, it would be easier to set `npm_config_nodedir` to the directory (which is the only use I've discovered so far)
