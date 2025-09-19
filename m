From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing `.override` interface stability
Date: Fri, 19 Sep 2025 20:59:26 +0000
Message-ID: <404946.c3313788175@nixpkgs.nixlore.dev>
In-Reply-To: <404946@nixpkgs.nixlore.dev>
References: <404946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404946#issuecomment-3313788175
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like Option 3. What do you think about this minor variation on it?

* Change the by-name overlay to look for `default.nix` instead of `package.nix`.
* If `default.nix` is missing, the by-name overlay acts as if it is the following:
   `{ callPackage }: callPackage ./package.nix { }`
* If `default.nix` is present, we `callPackage` it normally.
* Examples of non-trivial `default.nix`es:
  * `{ callPackage, foo_1_2_3 }: callPackage ./package.nix { foo = foo_1_2_3; }`
  * `{ python3Packages }: python3Packages.callPackage ./package.nix { }`

Advantages:
* Every file involved adheres to the same, already widespread ‘attrset → derivation’ interface; we don't have to teach any other signature to people.
* Both `callPackage` and `python3Packages.callPackage` examples look the same; there's no question of when to use a `packages` parameter or when to reference `./package.nix`.
