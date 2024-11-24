From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 3
Date: Sun, 24 Nov 2024 11:32:09 +0000
Message-ID: <335623.c2495952628@nixpkgs.nixlore.dev>
In-Reply-To: <335623@nixpkgs.nixlore.dev>
References: <335623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335623#issuecomment-2495952628
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is this a better approach? are you fine with it?

I think it's a better approach than what we had before.
Another idea: evaluate relevant VM tests (if any): this approach covers option declarations and stuff around those, but I think e.g. code that puts systemd untis together isn't affected?
It may also help to do `<module>.enable = true;`, evaluate and check if something happens that isn't a ("X is used but not defined")?

That being said, my main concern was that seemingly there didn't happen much QA during the past iterations and we somehow expected different results on followups, hence my first comment.

But, after going through the options, I don't really have a good answer on how to test these kinds of changes.
@Infinisil or @roberth you perhaps?
