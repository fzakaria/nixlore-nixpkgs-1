From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Sat, 07 Sep 2024 02:18:11 +0000
Message-ID: <331150.c2335004043@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2335004043
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems I forgot to comment.

The issue is that upstream itself is not currently aware when it breaks the DataModel; it isn't stabilized at all.

Every other week some new feature comes along that removes a type, renames a type or does something that potentially shifts an attribute index (or similar) in the database; then things break. I didn't design the DB, so I don't know the exact details; I'm not sure how trivial detecting an outdated DB is as-is. @halgari would know, since they designed that part of the backend.

The work on stabilisation is currently _expected_ to be started around a month from now; but I really can't give a concrete date of any sort with regards to when it will be there. I'd imagine November/December, things will stabilise.
