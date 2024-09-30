From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gamemode: use listsAsDuplicateKeys for settings
Date: Mon, 30 Sep 2024 18:58:16 +0000
Message-ID: <345121.r2338360164@nixpkgs.nixlore.dev>
In-Reply-To: <345121@nixpkgs.nixlore.dev>
References: <345121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345121#pullrequestreview-2338360164
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the fix @MithicSpirit! 

> No release note required but if it's really just the two and would be wrong for all other options, perhaps the route of adding an option would indeed be better.
> 
> You'd then just write a shell script for each which runs all the given commands.

I think it's ok to just keep `listsAsDuplicateKeys = true`. I'd like to avoid any special casing for individual options where possible.

From what I understand, `listsAsDuplicateKeys` just extends the type of settings to also accept a list value, and we can keep using single values for all the other options. In the edge case where a user ends up passing a list for an option that didn't expect multiple values, I don't see it as any different to passing a list to a JSON format setting that doesn't expect a list.

Reviewed-by: kira-bruneau <kira-bruneau@users.noreply.github.com>
