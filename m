From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Wed, 13 Nov 2024 15:14:08 +0000
Message-ID: <354543.c2473906627@nixpkgs.nixlore.dev>
In-Reply-To: <354543@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#issuecomment-2473906627
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update @rc-zb and sorry for not responding to review requests. I had in mind a different direction where this can go into, but I didn't have time yet to fully implement it, so it is currently a draft in:

https://github.com/NixOS/nixpkgs/pull/355681

A few notes on the current implementation here:

- I'm surprised that there are so many font families per font tarball, so on a 2nd thought, I'm not sure it is worth it.. Even with this information in the passthru, I don't think it'd help anyone use it for other configuration files.
- I'm not sure whether a Ruby script is easier to maintain etc in comparison to a JS script :). Why did you decide to change it? Also, the role of the `--local*` flags is not clear to me at the moment.

I hope to write for my implementation a script that would get as an argument a font specifier, and fetch all info of it from upstream's `fonts.json` file into a Nix expression. Then the Nix expression can be maintained independently afterwards. This demands from us maintainers only 2 tasks per font: Translate upstream's license into Nixpkgs' `lib.licenses.` attribute, and making the `meta.description` attribute fit our guidelines. I think this is worth it, as the descriptions are very nice to read when searching fonts, and our `lib.licenses.` have more information then upstream's plain strings (information like whether it is free or not).
