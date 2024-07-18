From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mini-RFC: Tagging GNOME collection for updating purposes
Date: Thu, 18 Jul 2024 08:03:57 +0000
Message-ID: <327572.c2235881220@nixpkgs.nixlore.dev>
In-Reply-To: <327572@nixpkgs.nixlore.dev>
References: <327572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327572#issuecomment-2235881220
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue is that not all packages we consider part of `gnome` collection use the update script for one reason or another.

And you still want to be able to update them in the same `nix-shell maintainers/scripts/update.nix` command when a Gnome version is released? Because they would belong to the `"gnome"` update collection? You could sort of "add them to this 'collection'" by giving them an `updateScript` attribute with a `.name == "gnome-update-script"`.

Another option would be indeed to add an additional attribute to the `updateScript` (perhaps name it `collection` (not plural)), and use that attribute for the `update.nix` predicate.

In either case I'd separate the `staging`/`master` target branch topic, from the "collection(s)" topic, since the former can be easily grasped by beginner Nixpkgs contributors without delving into the complexity of the Nixpkgs packages collections such as Gnome and Budgie, that is related to the later topic.
