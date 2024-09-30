From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: let `getAttrs` ignore nonexistent keys
Date: Mon, 30 Sep 2024 17:20:26 +0000
Message-ID: <345535.c2383760181@nixpkgs.nixlore.dev>
In-Reply-To: <345535@nixpkgs.nixlore.dev>
References: <345535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345535#issuecomment-2383760181
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to make sure I'm understanding you correctly, you're suggesting we change `lib.intersectAttrs` (and possibly `lib.removeAttrs`) to differ from their `builtins` counterparts and act like `Attrs -> Attrs -> Attrs` set functions?

Changing the `builtins` variant from its lib variant *feels* illegal, but I've never seen any written rule saying it's a no go. I suppose the only one I've seen that's currently deviating is `lib.foldl'` (but only due to a bug in nix?).

Would it be a bad idea to create a `[String] -> Attrs -> Attrs` variant for the time being, or as an alternative? I suspect there are a lot of areas where people might want to just remove/keep a few attrs, and having them create an attrset with a bunch of `null` values as input seems like a worse developer experience. Maybe we could create a better name for it so the intention is clearer than with `getAttrs`. If the name is a bit longer it might feel like you're opting in to postponing the errors as `getAttrs` will be the quicker one to reach for?
