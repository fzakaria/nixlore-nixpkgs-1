From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: implement autoPatchcilHook
Date: Wed, 29 Jan 2025 18:28:03 +0000
Message-ID: <373107.c2622514942@nixpkgs.nixlore.dev>
In-Reply-To: <373107@nixpkgs.nixlore.dev>
References: <373107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373107#issuecomment-2622514942
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It's not a worse packaging experiece, it just removes the magic that shouldn't be there to start with (as nothing in nixpkgs does the same nor should).
> 
> I fundamentally disagree with you on this, so I would really like some feedback from package maintainers.
> 
> There's a derivation which outputs something like `share/nuget/packages/avalonia.x11/[version]/.../Avalonia.X11.dll`.  That can be e.g.:
> 
> - output of `avalonia`
> - output of `fetchNupkg` for 'avalonia.x11'

Were it option number 1 I'd be perfectly fine with it because it'd be explicit that you're requesting another package from nixpkgs (with its own build script and patches to work in nix world as it is expected whenever you add a dependency to another package) so it having its own modifications is expected.
However the 2nd option doing anything other than just fetching the nuget package goes totally against the concept of fetchers. Imagine you do `fetchurl` and because it notices that there's a markdown file in the contents it then proceeds to automatically include a markdown to html renderer and converts them to html, that's not expected, it should just fetch the file like you told it to. They don't even extract compressed files, that's done in `unpackPhase` by `mkDerivation`.

> In either of these cases I think the dll should be patched in store.  This makes it quite simple to switch between them if necessary.

No, it should only be done in the first, because the 2nd is a fetcher so it should just do that. It is a fetcher so it should only fetch the package, no extra implicit magic to make things "easier".

> I'm not against changing `fetchNupkgs` to make it less 'magic', but I don't want to lose the ability to abstract it.

There's no "abstracting" to be done here. If you want extra processing then you use something else (like a nixpkgs package that wraps avalonia.x11 to patch it, some setup hook like `autoPatchcil`, add the libraries to `runtimeDeps` or have some reusable function that deals with avalonia somehow).
But a fetcher shouldn't do that nor should `buildDotnetModule`. They should be agnostic and not care about what they're building/fetching, be it a console app, asp.net core app or even a .NET Framework WinForms app.

> Also I've mentioned it above, but if you leave patching until the fixup phase of the leaf package, those assemblies will not work in build/check, etc.

Yes, however it isn't needed in every case, and if users need to do patching beforehand, they can do so in the `postConfigurePhase` or somewhere similar (and if they aren't, then we should fix `buildDotnetModule` so they're able to do so, or do that thing I mentioned similar to `mkYarnDeps` so they can add a `fixupPhase` to it).
Eagerly patching everything might end up with us wasting build time patching things that might not even be required, let's say a nuget package comes with a tool or test-only dependency, we'd be wasting our time and generating warnings for something that isn't even used. And I know in this case you'd say that the maintainer shouldn't have to worry about transitive dependencies, but that only applies for things that are already packaged in nixpkgs (which `fetchNupkgs` doesn't count as, it needs to be an actual `mkDerivation` or `buildDotnetModule` derivation). If they're using something like `deps.json`, then it's equivalent to adding them to the `srcs` of the `mkDerivation`, so you have to know about them as they aren't *properly* packaged.

EDIT:
Also, speaking of Avalonia, it's not some 9 headed hydra that's impossible to know how to package, there's plenty of examples of it being packaged in nixpkgs so it's not like a maintainer would have to figure it out from scratch.
They could just simply look at another package that includes it and copy what they do or we can start packaging commonly used nuget packages already adjusted to work with nix (like you already started with one of the avalonia versions) and they just add it to the `buildInputs`. I don't see the need for an overrides system when we can already use existing methods that all of nixpkgs uses. It was a good stopgap solution while `patchcil` didn't exist but now I don't see a need for it anymore.
