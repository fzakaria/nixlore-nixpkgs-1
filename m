From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.fileset: support fileFilter for file sets
Date: Sat, 31 May 2025 11:30:08 +0000
Message-ID: <411409.c2925011303@nixpkgs.nixlore.dev>
In-Reply-To: <411409@nixpkgs.nixlore.dev>
References: <411409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411409#issuecomment-2925011303
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be able to use filesets for changed paths, I also briefly considered to just `touch` all changed files (added / removed, too) before running the nix part. Then, they would exist. But I don't like that this requires us to do bash stuff before being able to call the nix code - I would really like the nix code to be as self-contained as possible.

I also thought about doing it without filesets.. but this all ends up in re-inventing a fileset-equivalent (or something less powerful) for pure strings.

Doing it with filesets is really clean, compared to the alternatives.

> This use case doesn't really align with what the fileset library was written for, which is to make importing of local paths into the store easier.

I remember having read about a similar question which was also turned down based on that argument ("that's not the goal of the fileset lib") a while back.

Yes, they might have been written with that goal in-mind, but that doesn't mean this can't be revised and the use-cases extended. As long as the original use-case still works well, I don't see a reason to restrict filesets that way. They are way too useful to keep it at that.

Is the "virtual" approach taken here the best? I don't know, I'd be happy to discuss that and alternatives.
