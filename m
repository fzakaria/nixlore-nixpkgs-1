From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Sat, 12 Jul 2025 10:03:15 +0000
Message-ID: <419255.c3065022014@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3065022014
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@emilazy~~

~~For further clarification:~~

~~I can analyse the lockfile in nix and change the properties of the derivation, just as long as it stays a single derivation (in this case a FOD).~~

~~The problem arises when the number of derivations is dynamic depending on some nix evaluation.~~

Nvm. This

https://nix.dev/manual/nix/2.30/language/import-from-derivation

Made it clear.

So the thing I can not do is, doing any readfile operation in nix on the result of a derivation, which especially means I can't read and analyse the lockfile in nix. Instead I have to pass the lockfile into the FOD, where a script analyses it.

This is unfortunate. So the 2 builds, the single FOD build, and the "import from lock" build, are quite orthogonal to each other. One needs to do the whole analysis inside a derivation, the other one outside the derivation, in nix.

I wish I understood this sooner 😄
