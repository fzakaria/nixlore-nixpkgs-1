From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: add ensureUsers.*.passwordFile option
Date: Mon, 22 Jul 2024 20:49:32 +0000
Message-ID: <326306.c2243790496@nixpkgs.nixlore.dev>
In-Reply-To: <326306@nixpkgs.nixlore.dev>
References: <326306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326306#issuecomment-2243790496
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you describe the ways in which your forsee this option to increase maintenance overhead? I have never been involved in the maintenance of the postgres module and therefore cannot reasonably judge this aspect.

* 23.11: giving all privileges to a user that isn't the owner of a database did not include the CREATE permission on the public schema anymore. In other words: users created with ensureUsers/ensurePermissions on fresh postgresql15 installs couldn't do `CREATE TABLE` causing migration scripts to fail (https://github.com/NixOS/nixpkgs/pull/266270) which was rushed into 23.11 with the help of @RaitoBezarius .
* 24.05: we discovered that glibc updates (causing collation updates) broke ensureDatabases: you couldn't do `CREATE TABLE` anymore if template1 had a collation mismatch (https://github.com/NixOS/nixpkgs/issues/318777). Yes, its status is wontfix/cantfix, but it still cost maintainer time.

> That discussion seems more concerned with whether the ensure* pattern itself is a good idea and I largely agree with the points made. I wouldn't mind if postgres users were stateless just like unix users; that'd be great actually. I never had a need for (semi-) stateful users in either case.

The former comment describes an approach I'd prefer to see rather than expanding on the convergent approach.
