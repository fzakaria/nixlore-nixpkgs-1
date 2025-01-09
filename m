From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam no longer starts due to dconf profile
Date: Thu, 09 Jan 2025 23:53:46 +0000
Message-ID: <372216.c2581467222@nixpkgs.nixlore.dev>
In-Reply-To: <372216@nixpkgs.nixlore.dev>
References: <372216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372216#issuecomment-2581467222
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @eclairevoyant Can you see if it works with this?
> 
> ```nix
> programs.steam.package = pkgs.steam.override { extraEnv.DCONF_PROFILE = "steam"; }
> ```
> 
> I'm trying to repro (also Sway with custom file-db) but am currently unable to have Steam fail to start. But if this succeeds for you it would at least further confirm that faulty dconf profile handling is in fact the problem

This results in the following error:

```
** (process:616400): ERROR **: 18:52:33.200: Error loading dconf profile 'steam': open '/etc/dconf/profile/steam': No such file or directory
```


> @eclairevoyant could you try to repro inside of a `build-vm` and then dumb down your config until it doesn't repro anymore?

I'll try.
