From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: use unpacked packages in store
Date: Wed, 17 Jul 2024 15:50:43 +0000
Message-ID: <327651.c2233646022@nixpkgs.nixlore.dev>
In-Reply-To: <327651@nixpkgs.nixlore.dev>
References: <327651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327651#issuecomment-2233646022
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me so far.

> we currently output .nupkg files next to the unpacked packages (as in ~/.nuget/packages). could this be avoided?

Maybe if in `fetch-deps` we generated a nuget lockfile we could avoid this, but other than that I don't see much of an alternative.

The issue is that nuget lockfiles don't support multi-RID restores, as it only works for the current RID, and if you put in a dependency for a different RID in the lockfile it'll complain that it doesn't need it.
Having one lockfile per RID also wasn't possible last time I tried.

> maybe the .nupkgs can be empty and still function as a source for the purpose of version detection?

Maybe if we keep only the nuspec file in there we could somehow hack the restore algo into supporting it, but I don't know how I feel about it, feels a bit flaky.

> maybe source and packages should be separate outputs?

I like this idea, I think it'd make things less confusing as one is supposed to be the target directory and the other a source.
