From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `finalAttrs.src.tag` breaks if `src` is overriden to use `rev`
Date: Mon, 23 Dec 2024 22:07:01 +0000
Message-ID: <367739.c2560365345@nixpkgs.nixlore.dev>
In-Reply-To: <367739@nixpkgs.nixlore.dev>
References: <367739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367739#issuecomment-2560365345
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the actual issue is depending on the internals of `src` at all, no matter the method to access it.

I've elaborated on this in https://github.com/NixOS/nixpkgs/pull/362692 before.

You should just define a tag and use it in both places; whether that's using finalAttrs, a let binding or whatever.
