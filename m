From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Nixpkgs entrypoint lib, `<flake>.lib.nixpkgs.configure`, `(import <nixpkgs>).configure`
Date: Mon, 28 Apr 2025 06:29:13 +0000
Message-ID: <402298.c2834110938@nixpkgs.nixlore.dev>
In-Reply-To: <402298@nixpkgs.nixlore.dev>
References: <402298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402298#issuecomment-2834110938
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther thank you for your excellent review.

I quite like your idea to provide an attribute-based interface for the Nixpkgs entrypoint. I think it qualifies as a "fluent interface", which is *generally* not something we should do in the Nix language, *but* this is an exception.

- Nix does not have classes that are compiled a way, nor even vtables that efficiently store sets of "methods", so this pattern must not be used in places where performance matters, such as `lib` functions or other frequently evaluated things like package builders.
- It's easy to do too much evaluation work after each step of the fluent builder, especially if it's not a dedicated builder. For example, adding a fluent builder to a package attrset (`type = "derivation";`) would be very costly.
- They're not even as nice syntactically as they are in dot-method-parentheses languages like Rust or Java. Basically it adds a soft requirement that all possible values can be enumerated into sets of attribute names.

In this case, the we have overriding concerns for each of these, so I think we should use the pattern, while adding a note in the implementation and manual that this style of interface should only be used for CLI-oriented wrapper interfaces (or "facades").

So I think we could have this in both a new file, as well as in the flake, and that's _even if_ flakes will have a better configurability feature at some point.
