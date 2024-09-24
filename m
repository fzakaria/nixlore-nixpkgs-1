From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: add a warning about its experimental state
Date: Tue, 24 Sep 2024 17:42:52 +0000
Message-ID: <344251.c2371921696@nixpkgs.nixlore.dev>
In-Reply-To: <344251@nixpkgs.nixlore.dev>
References: <344251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344251#issuecomment-2371921696
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIRC ofborg will now complain about any usages of the package.

:sob: 

>Also this is generally pretty bad UX and over time will teach people to ignore warnings.

Agreed, but it is a low-effort temporary solution that is better than _not_ informing the users IMO.

> Why not place a version file next to the database and exit if that mismatches?

This sounds more like something upstream should be doing, not us.

There's more to it than just the database, upstream advises that users must also ensure all games are in an un-modded state before using a new version of the app.

Versioned config was my initial proposal upstream, but their response was this will cause more problems than it solves and investing in a long-term solution isn't worth the effort when future (more stable) versions will have proper database scheme migration.

> Or display an error with zenity? Then people can act accordingly.

Is displaying GUI warnings common while evaluating packages? Or are you suggesting we wrap the package with a shell script that (e.g.) shows a dialogue window when the app crashes?

That sounds reasonable, but not something I want to invest effort into when this issue will likely only affect us for a handful of weeks or months.
