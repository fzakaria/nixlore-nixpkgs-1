From: "dmytrokyrychuk" <dmytrokyrychuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: 2.5.1 -> 2.7.1
Date: Tue, 24 Oct 2023 23:46:33 +0000
Message-ID: <263247.c1778234316@nixpkgs.nixlore.dev>
In-Reply-To: <263247@nixpkgs.nixlore.dev>
References: <263247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263247#issuecomment-1778234316
X-GitHub-Login: dmytrokyrychuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and runs with `doCheck = false`. Otherwise fails because `Stockfish/src/${nnueFile}` somehow disappears from the source directory during the build (it's still there after `postPatch`), which causes [`make net`](https://github.com/official-stockfish/Stockfish/blob/0024133b08777b578c1036eb1e4a36343b7fa1bb/src/Makefile#L932-L937) to fail trying to download the file.
