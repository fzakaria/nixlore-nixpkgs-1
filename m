From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add `testFilters` arg
Date: Thu, 22 Aug 2024 17:21:50 +0000
Message-ID: <336571.c2305272200@nixpkgs.nixlore.dev>
In-Reply-To: <336571@nixpkgs.nixlore.dev>
References: <336571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336571#issuecomment-2305272200
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GGG-KILLER thanks for your helpful feedback!

> given that test filters can be combined with boolean operators and parenthesis
>
> For example, how would the following filter look with this solution?
> 
> ```
> --filter "(FullyQualifiedName~UnitTest1&TestCategory=CategoryA)|Priority=1"
> ```

I could probably improve the wording of the inline docs; `testFilters` isn't intended to cover all advanced usage, for that you're better off using `dotnetTestFlags` manually.

My only goal was to allow additional filters to be added when using `disabledTests`, as currently it's either use `disabledTests` and don't specify any other filters, or use `dotnetTestFlags` and manually re-implement `disabledTests`.

In particular, this allows improving the nexusmods-app implementation.

I'm open to a better way of doing things though!

Perhaps the hook could scan through `dotnetTestFlags` to check for a flag starting with `"--filter"` and then _modify_ that instead of just blindly adding another `"--filter"` flag? This feels kinda like hidden magic though.

> Wouldn't the better idea here to receive a string and then combine that with the disabled tests?

I don't see what this offers other than making `disabledTests` compatible with some other filters?


> aren't we adding way too many things into `buildDotnetModule` that are already covered by the existing `dotnet{Restore,Build,Publish,Test}Flags` arguments?

Possibly. My interpretation of `disabledTests` existing in the first place was that the dotnet team don't mind including such helpers that wrap those `flags` arguments. I guess we could go the other direction and deprecate `disabledTests` entirely, but it does seem useful...
