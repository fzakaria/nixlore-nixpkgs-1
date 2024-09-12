From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 12 Sep 2024 19:43:58 +0000
Message-ID: <331150.c2347105266@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2347105266
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, my mistake. The desktop entry in `~/.local/share` appears to be leftover from a previous version/iteration.

Removing the file causes the new one to be used, which works correctly.

Running `NexusMods.App associate-nxm` appears to _not_ install a desktop entry, which is the correct behaviour.

I don't know if we want to do any cleanup for users updating from 0.4 to 0.6, as they will have both a desktop entry and an app config that will cause issues. I can't think of a good way to do such cleanup without potentially causing other issues...
