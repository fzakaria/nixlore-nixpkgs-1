From: "kylerisse" <kylerisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openrct2: 0.4.19.1 -> 0.4.20, asset fixes and overall cleanup
Date: Fri, 28 Feb 2025 23:11:46 +0000
Message-ID: <385785.c2691698427@nixpkgs.nixlore.dev>
In-Reply-To: <385785@nixpkgs.nixlore.dev>
References: <385785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385785#issuecomment-2691698427
X-GitHub-Login: kylerisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> > ERROR[/build/source/src/openrct2-ui/windows/Changelog.cpp:283 (ReadFile)]: Unable to read text file
> > ```
> 
> @kylerisse Are you willing to build this PR and test the changelog on your end as well? Just want to make sure I'm not doing anything wrong.

Weird, It's working for me. I did the following: 

1. updated the flake input I use for running 0.4.20 against my fork to use the branch from this PR, which updated the entry in my `flake.lock`.
```
      "locked": {
        "lastModified": 1740745432,
        "narHash": "sha256-AjMqCexBn5EIk2m83ODZJW3syFu38F+X6rE6sFou4TI=",
        "owner": "keenanweaver",
        "repo": "nixpkgs",
        "rev": "dda4a617fe7ef2e63b674228970dd7728259c9a6",
        "type": "github"
      },
```
2. ran `nixos-rebuild switch`
3. in my `config.ini` I reverted `last_run_version = "0.4.20"` to `last_run_version = "0.4.19.1"`
4. started OpenRCT2 and the Changelog popped right up!

I'm open to an alternative approach, but LGTM at this point.
