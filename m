From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Wed, 02 Jul 2025 22:30:21 +0000
Message-ID: <420575.c3029507388@nixpkgs.nixlore.dev>
In-Reply-To: <420575@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#issuecomment-3029507388
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So we'll have a list of meta attribute which gets added to the derivation as well. And `mainProgram`.
> 
> It would be nice if we can come up with another name (other than `meta`) to place them, I think.

Thanks, I've added `mainProgram`. Altough, `mainProgram` is an example of an attribute that previously would not cause a package rebuild so including it in `preserveMetaFields` from this PR now *would* cause a rebuild. But not a huge concern, since `mainProgram` likely won't ever change. 

I've renamed the new derivation field to `nixMetaJSON`.

Additionally, I've added a setupHook to also write this `nixMetaJSON` to the derivation output.
