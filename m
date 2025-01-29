From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: implement autoPatchcilHook
Date: Wed, 29 Jan 2025 16:59:23 +0000
Message-ID: <373107.c2622202771@nixpkgs.nixlore.dev>
In-Reply-To: <373107@nixpkgs.nixlore.dev>
References: <373107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373107#issuecomment-2622202771
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not a worse packaging experiece, it just removes the magic that shouldn't be there to start with (as nothing in nixpkgs does the same nor should).

I fundamentally disagree with you on this, so I would really like some feedback from package maintainers.

There's a derivation which outputs something like `share/nuget/packages/avalonia.x11/[version]/.../Avalonia.X11.dll`.  That can be e.g.:

- output of `avalonia`
- output of `fetchNupkg` for 'avalonia.x11'

In either of these cases I think the dll should be patched in store.  This makes it quite simple to switch between them if necessary.

I'm not against changing `fetchNupkgs` to make it less 'magic', but I don't want to lose the ability to abstract it.

Also I've mentioned it above, but if you leave patching until the fixup phase of the leaf package, those assemblies will not work in build/check, etc.
