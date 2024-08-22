From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add `testFilters` arg
Date: Thu, 22 Aug 2024 17:37:41 +0000
Message-ID: <336571.c2305299480@nixpkgs.nixlore.dev>
In-Reply-To: <336571@nixpkgs.nixlore.dev>
References: <336571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336571#issuecomment-2305299480
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could probably improve the wording of the inline docs; `testFilters` isn't intended to cover all advanced usage, for that you're better off using `dotnetTestFlags` manually.
> 
> My only goal was to allow additional filters to be added when using `disabledTests`, as currently it's either use `disabledTests` and don't specify any other filters, or use `dotnetTestFlags` and manually re-implement `disabledTests`.

Yeah makes sense, if you're doing this to enable the 90% case, it'd just be nice to add this to the comment/docs.

> In particular, this allows improving the nexusmods-app implementation.

I'd consider this yet another point to think about, if only a single app has needed this, is it worth adding to the base `buildDotnetModule` or just leave it as an abstraction in the package itself that generates a `--filter` flag?

> Perhaps the hook could scan through `dotnetTestFlags` to check for a flag starting with `"--filter"` and then _modify_ that instead of just blindly adding another `"--filter"` flag? This feels kinda like hidden magic though.

Yeah, I'm not a fan of this idea either, we'd have to parse the filter and stuff which would be too much work and not worth it.

> > Wouldn't the better idea here to receive a string and then combine that with the disabled tests?
> 
> I don't see what this offers other than making `disabledTests` compatible with some other filters?

It'd be to make this compatible with any and all filters, given that the current solution could be achieved with `concatStringSep "&" testFilters`.

> Possibly. My interpretation of `disabledTests` existing in the first place was that the dotnet team don't mind including such helpers that wrap those `flags` arguments. I guess we could go the other direction and deprecate `disabledTests` entirely, but it does seem useful...

I mean, the disabled tests part exist in other languages' modules, I haven't seen something like `testFilters` *yet* but I don't have much experience with other languages' packing methods.

I don't like the way the current `disabledTests` works because it's restricted to test names and doesn't let you use other factors but it's too late to change now. I guess my aversion to this solution is that it feels like a workaround around the restrictions that the current `disabledTests` implementation has, but if that's the only way to do it then there's nothing to discuss.
