From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: fetching the same repo from different places causes a different FOD, incompatible with other fetchers
Date: Wed, 09 Oct 2024 02:04:25 +0000
Message-ID: <347212.c2401126697@nixpkgs.nixlore.dev>
In-Reply-To: <347212@nixpkgs.nixlore.dev>
References: <347212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347212#issuecomment-2401126697
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could actually have our cake and eat it too here when CA-drvs became a thing. I'm not sure how their current incantation works in this regard but they could be made to consider any FOD with the same hash an instance of the same CA-drv. Although I don't know whether I'd like them to be invalidated by that as that'd imply any new instance of the FOD would need to be realised first before being considered an instance which wouldn't solve my initial problem which spurred this issue.

> I do agree that naming it source can oftentimes be very misleading or just plain confusing to see in the /nix/store, but I feel like thats a trivial detail.

I think so too. The `source` name is bad for easy discoverability but you're not supposed to discover based on store paths as we have the high-level Nix expressions to process drvs with much richer information than what could be expressed in a path name.

> What we could do is directly expose the name attribute and allow maintainers to set it. That way, even if the source changes, so long as you provide the right name and content, the FOD should produce identical output.

This is the status quo: You can already pass any `name` you like as the caller of `fetchgit`.

What this issue is about is changing the *default* for the `name` parameter in `fetchgit`. Perhaps I should have been more explicit about that.
