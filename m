From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonRelaxDepsHook interferes with one-line postBuild
Date: Wed, 02 Apr 2025 06:23:30 +0000
Message-ID: <395297.c2771452704@nixpkgs.nixlore.dev>
In-Reply-To: <395297@nixpkgs.nixlore.dev>
References: <395297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395297#issuecomment-2771452704
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens if you write it like this?

```
  postBuild = ''
    echo "reached postBuild"
  '';
```
I think that would also fix it.

Of course a proper fix would be nice. I'm not sure why the line you linked doesn't read `postBuildHooks+=(pythonRelaxDepsHook)`, maybe there is some ordering issue with other build hooks.

(quick note: I have edited your post to tag the correct hexa, their GH handle is not their maintainer name)
