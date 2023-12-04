From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.fileset` should have a way to filter directories
Date: Mon, 04 Dec 2023 12:23:54 +0000
Message-ID: <271307.c1838527985@nixpkgs.nixlore.dev>
In-Reply-To: <271307@nixpkgs.nixlore.dev>
References: <271307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271307#issuecomment-1838527985
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `lib.fileset.withinDirectory "target" ./.`

This requires quite a long stretch of creativity to match it to the original problem. I would not be opposed to a helper function that takes care of this elaborate thinking, ie something like `removeDirectories = dirs: fileset: difference fileset (withinDirectories dirs)`. Its documentation can be short and sweet because of the simple definition, and the documentation of the primitive operation `withinDirectories`.

> `withinDirectories`

`subdirectoriesWithName`?

-----

Hmm, I just noticed that I got the plural `dirs` "wrong" earlier. Maybe `withinDirectories` should accept a list, just to avoid confusion? We then have two plurals: a plural in the directory argument, and a plural in the possibility to match multiple directories in the tree.
