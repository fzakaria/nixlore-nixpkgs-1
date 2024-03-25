From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Mon, 25 Mar 2024 02:56:58 +0000
Message-ID: <293838.c2017122498@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2017122498
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and remember, indexing an unset field is only an error if it there is no default value

"Unset" is not the same as "set as empty by default".

> why is it a bad herustic?

How do I start...

1. Such a polemic PR with potential to touch substantial and sensitive parts of Nix [should be proposed via RFC](https://github.com/NixOS/rfcs?tab=readme-ov-file#when-this-process-is-followed).

1. According to you yourself and @Aleksanaa , fields like `downloadPage` and  `homepage` are less than suitable for the purposes of storing links for repositories. Why should we expect the same will not happen with an undocumented feature? Your own words argue against you here.

1. Being undocumented, such `src.meta` feature can be easily discarded, and way more when they don't trigger a rebuild.

   Indeed, why not deleting such instances of `src.meta` right now?

1. We know from Artturin that [`meta` fields can be deleted without much hassle](https://github.com/NixOS/nixpkgs/commit/33cce15e42e4086ea26b5fc026a2de3ca2e07f29) and no one will care.
 
   After all, [no one cared to remove `meta.repositories` field in that long past](https://github.com/NixOS/nixpkgs/pull/165512) (miss you, WOP), whereas a single guy ignited a holy war because [Nixpkgs nuked a SLAPPed software](https://github.com/NixOS/nixpkgs/pull/295587).

  Further, arguments for removing `changelog` and `downloadPage` were given here, in a conversation for adding a new, arguably more useful field.

  On the other hand, adding a single `meta.categories` field [required a whole year](https://github.com/NixOS/rfcs/pull/146).

Using such a sliding quicksandy ground is asking for trouble.

> so, using `src.meta.homepage` is bad, but if we add a new field that does the exact same thing, that's reliable?

Correct!

Because that new field does precisely what it is purposed to do: point to a repository.

Also, because it can be documented in an unambiguous way. No one will need to update [`meta.homepage`](
https://ryantm.github.io/nixpkgs/stdenv/meta/#var-meta-homepage) in order to say something like "sometimes it point to the upstream home page, but in some corner, undocumented cases it points to a source code repository".
