From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] simutrans: 121.0 -> 124.3.1; adopt, refactor
Date: Thu, 02 May 2024 05:26:32 +0000
Message-ID: <308395.c2089609175@nixpkgs.nixlore.dev>
In-Reply-To: <308395@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395#issuecomment-2089609175
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional notes:

---

`simutrans_binaries` is defined here:

https://github.com/NixOS/nixpkgs/blob/53f114f694a0b97b156cdc60fd2448fb5133b91b/pkgs/top-level/all-packages.nix#L37447-L37449

It could easily be changed to `simutrans-unwrapped`, which i believe is the convention other packages generally follow? I haven't, mainly because i'm not sure if i should.

---

Should we add a `.desktop` file? [Arch does it](https://gitlab.archlinux.org/archlinux/packaging/packages/simutrans/-/blob/main/simutrans.desktop?ref_type=heads) and it makes sense, since Simutrans is a GUI application. Currently, it doesn't appear in my fuzzel or similar, because it's lacking a desktop file.

---

Should PakSets maybe be a package set? That's kinda what it is, but i'm not familiar with how to create them or if/when i should. 

Previously, they were not exposed at all, and could be customized only by changing a magic string `config.simutrans.paksets`, but i've changed the package to be overridable instead, so now to achieve the same thing you can do `pkgs.simutrans.override { paks = [ ... ]; }` where `paks` is an array of PakSets, which you can take from [`pkgs.simutrans.pakSpec`](https://github.com/NixOS/nixpkgs/blob/53f114f694a0b97b156cdc60fd2448fb5133b91b/pkgs/games/simutrans/default.nix#L181). The main benefit of this is that a user can add their own PakSets, as i mentioned. But, this attribute feels like maybe an awkward place to expose `pakSpec`? This is mainly because it's not necessarily part of `simutrans` itself (there exists forks of Simutrans, e.g. Simutrans Extended, which also accept these PakSets, so it's weird to reference the "wrong fork" if you wanna customize them). PakSets would nautrally lend themselves to being a package set, sorta like gnome extensions and vim plugins. but that feels overkill maybe?

An alternative way is to expose `pakSpec` as the `paks` attribute in the override, instead of it being an array. Then, consuming code that wants to "pick" just some paksets could do something like `pkgs.simutrans.override ({ paks }: { paks = { inherit (paks) pak64 pak128 "pak192.comic"; }; })`, which still lets them add their own alongside by putting `"pak92.my_fancy_one"` as another key.

They could also be exposed as top-level packages flat alongside Simutrans, but this has a major downside of it being nontrivial to select "all paksets please". The main advantage of doing it as a custom package set is that it allows for overlays. But again, is it necessary at all?
