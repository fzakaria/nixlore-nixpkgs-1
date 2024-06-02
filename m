From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: 2.1.2 -> 2.2.0; {nixf,nixt}: init
Date: Sun, 02 Jun 2024 11:30:46 +0000
Message-ID: <316394.c2143811739@nixpkgs.nixlore.dev>
In-Reply-To: <316394@nixpkgs.nixlore.dev>
References: <316394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316394#issuecomment-2143811739
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.recursiveUpdate` looks very useful in this case, but it breaks `builtins.unsafeGetAttrPos` as the latter cannot understand what happens. This further breaks `meta.position` and nix-update (https://github.com/Mic92/nix-update/blob/c8ba353d2222993423b6f69d08c02370cc599522/nix_update/eval.py#L154-L161).

So another day another lesson 😵‍💫
