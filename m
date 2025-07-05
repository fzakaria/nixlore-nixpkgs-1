From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Rename murmur package and module to mumble-server
Date: Sat, 05 Jul 2025 19:26:36 +0000
Message-ID: <417105.c3039780753@nixpkgs.nixlore.dev>
In-Reply-To: <417105@nixpkgs.nixlore.dev>
References: <417105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417105#issuecomment-3039780753
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I will just add a note to 25.11 that `murmur` got deprecated and will be removed in 26.05. I've added an alias pointing to mumble-server for compatibility.
> 
> I haven''t yet found out how the deprecation workflow works in nix, do you know about a documentation about it that you like?

I'm not aware of anything specific. I just try to find something that is reasonable for that specific case. For example, Mumble is not very huge or complex. It also doesn't have multiple versions / releases within nixpkgs, which need to be compatible in between like being able to switch database versions. It also doesn't have any other critical relations to packages or services.

So, changing the package name should be easy and shouldn't cause bigger issues, but I can understand it can be annoying to get an error during a NixOS update. Some might want to do the update first and do changes later. Also, adding an alias for one release is trivial and doesn't cost us anything.

Same for the module. It's not very huge and I'm not aware of links to others. Changing the module name from murmur to mumble-server is easy, but the change causes an error during the update. So adding an alias for one release is trivial as well and gives people time to get things done.

Deprecating the murmur related state directories is a bit more complicated. Changing the paths from /var/lib/murmur (just guessed, didn't look it up) to /var/lib/mumble-server will breaks things. Same with the system user, and maybe other things. So we need to make that conditional on the NixOS state version variable. Existing NixOS versions will keep using /var/lib/murmur while upcoming versions will use the new name everywhere. This condition should last for quite some time (probably some years).
