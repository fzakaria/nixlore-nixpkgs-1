From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumafly: use dotnet sdk 9 as sdk 7 has been marked insecure
Date: Wed, 11 Dec 2024 17:37:19 +0000
Message-ID: <360640.c2536658534@nixpkgs.nixlore.dev>
In-Reply-To: <360640@nixpkgs.nixlore.dev>
References: <360640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360640#issuecomment-2536658534
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately yes :(

Running fetch-deps all the time is not going to break updates, it's just a waste of resources for whoever is running the automated update jobs.  I don't know how that infrastructure works, so I'm not sure how big a problem it is.

> Should we stick the the old method where we get the current and latest version, exit if they are the same, else run update-source-version (or nix-update) and the fetch-deps script or do you have a nicer idea?

I think we could get the version from the derivation before and after calling `nix-update` and then run fetch-deps if it changes.  That would be pretty simple to implement, and it wouldn't require duplicating any of the actual update logic (interacting with the source repo, etc).

I'd need to do some investigation to know if a better way is possible.
