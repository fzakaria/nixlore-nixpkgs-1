From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: fix typo in darwin build steps
Date: Sat, 12 Oct 2024 21:39:20 +0000
Message-ID: <348045.c2408706991@nixpkgs.nixlore.dev>
In-Reply-To: <348045@nixpkgs.nixlore.dev>
References: <348045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348045#issuecomment-2408706991
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xyven1 only tangentially related to this PR, but do you know what is going on in the linux `postInstall`?

https://github.com/NixOS/nixpkgs/blob/9ed5dad1e5143bfeedc2c312f83c3de442935d30/pkgs/by-name/si/sioyek/package.nix#L68-L71

If I check with `tree`, `keys.config` and `prefs.config` are already copied to `/etc/sioyek` and `shaders` and `tutorial.pdf` are already under `share/sioyek/shaders` and `share/sioyek/tutorial.pdf`. It seems we can replace

https://github.com/NixOS/nixpkgs/blob/9ed5dad1e5143bfeedc2c312f83c3de442935d30/pkgs/by-name/si/sioyek/package.nix#L51-L53

with

```nix
     substituteInPlace pdf_viewer/main.cpp \ 
       --replace-fail "/usr/share/sioyek" "$out/share/siyoek" \ 
       --replace-fail "/etc/sioyek" "$out/etc/sioyek"
```

and remove lines 68--70. Having them outside clutters my nix profile (`~/.local/state/nix/profiles/profile/etc`) as they're in top level `/etc` instead of `/etc/sioyek`. Just a thought, maybe we shouldn't try fix what isn't broken :p.  

Also we are missing `keys_user.config` and `prefs_user.config` but I guess the intention was to have those be editable in `/etc` (they are empty files), which is not something that terribly matters for the package.
