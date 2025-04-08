From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Tue, 08 Apr 2025 09:04:57 +0000
Message-ID: <391520.c2785748263@nixpkgs.nixlore.dev>
In-Reply-To: <391520@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#issuecomment-2785748263
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to hide these tests somewhere internally? I mean, grammars are not to be packaged, and it is good to find regressions, but it is very bad to stop the updates because of some minor issue (grammars are not that important, but if we notice a huge spike of failures, we should not ship it to users).

We could run it as a part of vimPlugins update, but without blocking the whole updates. Just diff the failures and resolve them separately
