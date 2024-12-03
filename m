From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix: Generated file not formatted
Date: Tue, 03 Dec 2024 22:50:58 +0000
Message-ID: <358025.c2515712501@nixpkgs.nixlore.dev>
In-Reply-To: <358025@nixpkgs.nixlore.dev>
References: <358025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358025#issuecomment-2515712501
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Short term solution

> In ~~#361563~~ _#361579_ I have a change to run nixfmt by default after nuget-to-nix. i.e.
> 
> > Modify nuget-to-nix to make the generated file formatted;
> 
> I know there are objections to that doing that, but to me the most pressing problem is described above:
> 
> > For people who are packaging dotnet applications and meet with nixfmt-check failing: before a long-term solution is decided, temporarily we just merge PR with the check failing anyway ([#360598 (comment)](https://github.com/NixOS/nixpkgs/pull/360598#discussion_r1864670345)). There is no need to run nixfmt in the updater script.

I agree this is a reasonable short term solution. Especially if you don't want to wait for someone to implement json lock files.

Anyone with objections should be reassured by it being temporary, while anyone running into CI failures will have an immediate solution.

## Excluding auto-generated files from formatting

> I would still prefer "Exempt generated files from nixfmt-check" as a short term solution, but that doesn't seem to be going anywhere.

I don't see this as a viable "short-term" solution, since it is higher effort than https://github.com/NixOS/nixpkgs/pull/361563 and likely no less effort than converting the nuget lock files to json. It's also seemingly unpopular with the formatting team, who consider it an unnecessary complexity.

## JSON lock files

> I'm also not strongly against the idea of "Generate JSON (or alike) instead of Nix", but I don't see a simple way to do it without breaking compatibility, or maintaining some ugly hacks.

@SuperSandro2000 seemed ok with this being a breaking change, on the provision that all in-tree lockfiles are updated within a single commit:

> > I don't think there's a strong objection to generating nix, however it was noted that importing nix can be slower than importing JSON/TOML and that it is almost always unnecessary to generate nix, since a data-format such as JSON should be able to represent anything generated automatically.
> 
> That could be done and would probably be fine. I think if we do that, we should do it in one treewide commit to avoid having to create any compatibility code.
> _From https://github.com/NixOS/nixpkgs/pull/325053#issuecomment-2295316710_


Personally I'd prefer to have it be a non-breaking change, to support out-of-tree users, but I appreciate that adds complexity.

However, I'm not convinced it needs anything too hacky, especially if we can trust the file extension to indicate whether the lockfile is json or nix. Were you thinking of any specific parts of the implementation, that may end up being ugly?

---

I don't think it should be necessary to have a backwards-compatible updater though? Does the updater even get used out-of-tree?

At the most, perhaps auto-removing `.nix` files that have been replaced with `.json` by an update script?

### Proposed backwards-compatibility importing

I'm imagining a backwards-compatible import could look like:

```nix
fetchNuGet: lockfile:
let
  # Detect filetype, using filename suffix
  isJson = lib.hasSuffix ".json" lockfile;

  # Select import vs importJSON
  import' = if isJson then lib.importJSON else import;

  # Load the data, by applying fetchNuGet
  load =
    fnOrList:
    # Legacy impl: pass fetchNuGet as a fn arg
    if builtins.isFunction fnOrList then
      fnOrList { inherit fetchNuGet; }
    # New impl: map over list, applying fetchNuGet
    else builtins.map fetchNuGet fnOrList;
in
load (import' lockfile);
```
