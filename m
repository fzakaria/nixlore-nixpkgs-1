From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gamemode: use listsAsDuplicateKeys for settings
Date: Mon, 30 Sep 2024 22:05:30 +0000
Message-ID: <345121.c2384263923@nixpkgs.nixlore.dev>
In-Reply-To: <345121@nixpkgs.nixlore.dev>
References: <345121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345121#issuecomment-2384263923
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From what I understand, `listsAsDuplicateKeys` just extends the type of settings to also accept a list value, and we can keep using single values for all the other options. In the edge case where a user ends up passing a list for an option that didn't expect multiple values, I don't see it as any different to passing a list to a JSON format setting that doesn't expect a list.

It also seems to override the merging mechanism s.t. if some value is set multiple times, then it's merged as a list (which means it's set multiple times in the .ini). IMO, this is desirable for the scripts, since it means that if multiple scripts are set, then they are all present in the config. However, for anything else, I think that it's bad, as it'll effectively silently override earlier values with later ones, rather than throwing an error that they couldn't be merged.
