From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-{gc,optimise}: make `dates` parameter more consistent
Date: Tue, 07 Jan 2025 21:40:56 +0000
Message-ID: <371483.c2576273229@nixpkgs.nixlore.dev>
In-Reply-To: <371483@nixpkgs.nixlore.dev>
References: <371483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371483#issuecomment-2576273229
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are many other modules than the specific three mentioned there that could do with being standardized. I just set up [this search](github.com/search?q=repo%3ANixOS%2Fnixpkgs+lang%3Anix+%2Fsystemd.time[^rds]%2F+&type=code), using regex to avoid instances of `systemd.timers` or `systemd.timedated`. I'm sure it's not perfect, but it paints a strong enough picture. The types I saw used most often after scrolling through: 
- `str` (the most common by far)
- `singleLineStr`
- `listOf str`
- `either str (listOf str` (allowing both)
- `unitOption` (seen [here](https://github.com/NixOS/nixpkgs/blob/b4047da3b4f077c63dcab41532c3fc49668e061d/nixos/lib/systemd-unit-options.nix#L629C7-L639C9). Intruiging, but a bit overly-verbose in my opinion.

Of these, I'd say the main three options are `str`, `listOf str`, and `either` (allowing both). 

I personally think lists are the most clear when it comes to signaling to the user that multiple dates are accepted, but it would be a breaking change for many modules. Most people will also only put in one date, so they would end up constantly having to go through the inconvenience of a wrapping list. 

If we decided not to go with `listOf str`, I think `str` would be my second choice. While I'm annoyed by the expected comma separator, I find `either` too ambiguous. People don't expect a list to take multiple types, and won't realize it unless they actually check the source code. 

Final note - if we were to make a treewide change, I'd like to actually make a `dates` type in `lib.types`, and then just have all the modules use that as their type. This would set things up for the future well. Some documentation would also be nice. I realize I'm putting a lot on your plate for a PR that started out small - so I'm happy to collaborate with you on setting these things up if you're interested.
