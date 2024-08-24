From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Sat, 24 Aug 2024 10:17:37 +0000
Message-ID: <335666.c2308314046@nixpkgs.nixlore.dev>
In-Reply-To: <335666@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#issuecomment-2308314046
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm currently looking into how I can fallback to the default better.

I'm currently running a local build through with this check, which should be the same as before:
```
IFS="=" read -r name default <<< "$arg"
local -n nameref="$name"
if [[ ! -n "${nameref[@]}" && -n "$default" ]]; then
            targetref+=( "$default" )
```
@tie do you see any problem with that approach?
