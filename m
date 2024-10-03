From: "mhdask" <mhdask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Thu, 03 Oct 2024 20:42:19 +0000
Message-ID: <344300.c2392296164@nixpkgs.nixlore.dev>
In-Reply-To: <344300@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#issuecomment-2392296164
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > This is odd. TypeORM seems to check if the table exists before actually trying to create it. [typeorm/typeorm@`e7649d2`/src/migration/MigrationExecutor.ts#L496](https://github.com/typeorm/typeorm/blob/e7649d2746f907ff36b1efb600402dedd5f5a499/src/migration/MigrationExecutor.ts#L496)
> > > Could this be an issue with the search path?
> > 
> > 
> > @Scrumplex Is this something i can check?
> 
> It would be interesting to see if there are any unexpected differwnces between the original database dump from the container and your current state. Perhaps you could try to dump your current NixOS database and diff the two files. Obviously the media paths are going to be different, but perhaps something else is wrong too?

Im not sure which two dumps you want to compare, the one from the original (docker) database dump, and the new nixos service version?
I actually dont have difference in media paths, but I do run into the problem with the earthdistance thing.

UPDATE:
I finally figured it out - In my old setup, my database user was called `postgres`, so i had to run a command:
 `sed "s/Owner: postgres/Owner: immich/g" immich-fixed-search-path.sql` to fix that issue.
After running that, and importing the database, I no longer got that same error
