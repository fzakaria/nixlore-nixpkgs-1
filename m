From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows: cleanup & refactor checkouts
Date: Mon, 26 May 2025 07:48:55 +0000
Message-ID: <410791.c2908883222@nixpkgs.nixlore.dev>
In-Reply-To: <410791@nixpkgs.nixlore.dev>
References: <410791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410791#issuecomment-2908883222
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `gitTracked`

This actually sets `shallow = true;` but I encountered another bug in nix, where the revCount is computed anyway. This is also fixed in: https://github.com/NixOS/nix/pull/13260

`nix flake check` can be worked around today by `nix flake check git+file:///path?shallow=1`. https://github.com/NixOS/nix/pull/13260 make this the new default.
