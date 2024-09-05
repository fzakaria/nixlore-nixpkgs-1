From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 05 Sep 2024 21:26:08 +0000
Message-ID: <331150.c2332655884@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2332655884
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I assumed nixpkgs has (or had?) a good reason for doing it

Honestly I've found that's not the case with .NET usually ;)

> I assume this is only useful when packaging avalonia from src, not a package that gets it from nuget?

No, it's for building the applications. It effectively does the same thing as my avalonia PR but in a very hacky way

> Can nexusmods-app modify the targets of its dependencies? I.e. can we replace avalonia's InjectAvaloniaXamlOutput target by adding a file to nexusmods-app's src, e.g. in the patches or checkout phases?

Yes

> will running fetch-deps again pick up the backported version, or would that require nexusmods-app bumping its dependencies

It would have to be bumped [here](https://github.com/Nexus-Mods/NexusMods.App/blob/b37666c9609db7da22e824686fc18e179a046aa4/Directory.Packages.props#L50)
