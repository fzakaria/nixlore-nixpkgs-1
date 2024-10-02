From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gamemode: use listsAsDuplicateKeys for settings
Date: Wed, 02 Oct 2024 14:09:26 +0000
Message-ID: <345121.c2388745540@nixpkgs.nixlore.dev>
In-Reply-To: <345121@nixpkgs.nixlore.dev>
References: <345121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345121#issuecomment-2388745540
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It also seems to override the merging mechanism s.t. if some value is set multiple times, then it's merged as a list (which means it's set multiple times in the .ini). IMO, this is desirable for the scripts, since it means that if multiple scripts are set, then they are all present in the config. However, for anything else, I think that it's bad, as it'll effectively silently override earlier values with later ones, rather than throwing an error that they couldn't be merged.

Wow sorry, I didn't realize that's what you meant in the PR description, thanks for finding this! To me this just seems like a bug with `listsAsDuplicateKeys`. I'm sure any other module that's using this is going to have the same problem, I just don't think it's been noticed before.

> Your solution combines multiple scripts into one big script to be run by gamemode. However, it does not allow having multiple, distinct scripts to be run by gamemode, each with their own timeout.

Hmm, yeah this is pretty tricky. I still don't think it'd be the right approach to define a custom option for each setting, but it looks like the ini generator just isn't capable of supporting what we want without `listsAsDuplicateKeys = true`.

I still think the simplest thing for gamemode would be to keep the current changes, but open up a new PR to fix the unexpected merge behaviour of `listsAsDuplicateKeys` for non-list options.
