From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.langgraph: Use correct test directory
Date: Fri, 08 Nov 2024 19:38:36 +0000
Message-ID: <354345.c2465620127@nixpkgs.nixlore.dev>
In-Reply-To: <354345@nixpkgs.nixlore.dev>
References: <354345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354345#issuecomment-2465620127
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see this in the failing darwin logs:
> 
> ```
> Cannot nix-instantiate `python312Packages.langgraph.passthru.tests` because:
> error: attribute 'tests' in selection path 'python312Packages.langgraph.passthru.tests' not found
> ```
> 
> Is it something we need to fix in here?

It's saying we don't have passthru tests, which is true. I wonder if the trigger was the way this set the update script:
```sh
 passthru = {
   updateScript = langgraph-sdk.updateScript;
 }
```

If this generated a whole passthru object with undefined fields, we could get that test error.

I've pushed a change to make this setting a one-liner, I expect that will do it.
