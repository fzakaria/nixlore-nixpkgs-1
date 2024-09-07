From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Sat, 07 Sep 2024 02:27:35 +0000
Message-ID: <331150.c2335007056@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2335007056
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue is that upstream itself is not currently aware when it breaks the DataModel; it isn't stabilized at all.

Sure. I understand that makes a "proper" solution difficult. And the active development could make it less of a priority too.

But if we're expecting _most_ versions to have breaking changes for a while, wouldn't nesting the config+state dirs under a _versioned_ directory make sense as an **interim** solution?

This would have the effect of giving each release its own isolated config/state such that it is unaffected by other versions.

It'd also allow for users to go back and forth testing old/new builds without needing to wipe the respective state each time.

> you can technically run the App with the `uninstall-app` commandline parameter on version change

That's helpful to know, but it's still something end-users would need to perform. When installed through distro packages, users may not even immediately notice that NM.A was updated; updating their whole system could mean updating hundreds of packages.
