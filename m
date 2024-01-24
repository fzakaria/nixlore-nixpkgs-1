From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use new tmpfiles API
Date: Wed, 24 Jan 2024 04:43:44 +0000
Message-ID: <280373.c1907367480@nixpkgs.nixlore.dev>
In-Reply-To: <280373@nixpkgs.nixlore.dev>
References: <280373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280373#issuecomment-1907367480
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are we settling on 10-<service-name> as the default name to use for the settings file? I'm not sure what the split is currently, nixpkgs-wide (between numbered prefix and bare service name), but that seems to go somewhat against the spirit of just using the NixOS module system IMO (since it implies that overriding the files through lexical order is expected).
>
> Anyway, I haven't really seen anybody argue for one or the other yet: I'm just curious if there was some conversation about that point I might have missed.

Good question!

I chose to blindly follow the format that was used in the example added in original PR for arbitrary reasons. But I have seen other people use it without the number prefix. The only discussion I can find related to this topic would be https://github.com/NixOS/nixpkgs/pull/262731#discussion_r1367894061, which seems to come to the conclusion that it's best to leave it up to the module author and user to choose. Maybe we could use this PR for extended discussion?

AFAIK, the settings inside these kinds of files aren't really ordered in any meaningful way, so adding new rules for the same service into a different file doesn't make sense to me. And if you'd need to override something like the user or the group, it could easily be done through the module system, potentially requiring use of `mkForce`. Maybe there's a case to be made for packages that vendor their own tmpfiles configuration, if any?

Do you have any thoughts @arianvp, @Lassulus, @aanderse, @nikstur?
