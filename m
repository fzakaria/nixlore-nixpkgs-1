From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schedtool: fix build with gcc 13
Date: Fri, 27 Dec 2024 09:36:33 +0000
Message-ID: <368504.r2523878538@nixpkgs.nixlore.dev>
In-Reply-To: <368504@nixpkgs.nixlore.dev>
References: <368504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368504#pullrequestreview-2523878538
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems ok. whether an int or a pointer I believe that both are treated as the same size for a variadic function, and it is sign extended with `intptr_t` so that LGTM.

[edit] tho I guess since policy is a signed type it will get sign extended regardless of casting to an `intptr_t` or `uintptr_t` -- sorry am a little rusty.

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
