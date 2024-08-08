From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] foot: 1.17.2 -> 1.18.1
Date: Thu, 08 Aug 2024 22:55:41 +0000
Message-ID: <331804.c2276815334@nixpkgs.nixlore.dev>
In-Reply-To: <331804@nixpkgs.nixlore.dev>
References: <331804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331804#issuecomment-2276815334
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you also revert the switch to `finalAttrs`? It is misleading here since the whole idea is to have stuff that is independent of overrides by default (the stimulus file) to save on rebuilds. Consequently, we need to have `version` in the `let` and we gain nothing by using `finalAttrs` except confusing people who've read the source and are wondering why overriding source doesn't change the stimulus stuff.
