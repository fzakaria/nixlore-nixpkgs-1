From: "fehrenbach" <fehrenbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.frink: init at 2.2.2p4
Date: Sat, 22 Feb 2025 20:39:01 +0000
Message-ID: <384219.rc1966596877@nixpkgs.nixlore.dev>
In-Reply-To: <384219.rc1966547180@nixpkgs.nixlore.dev>
References: <384219@nixpkgs.nixlore.dev> <384219.rc1966547180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384219#discussion_r1966596877
X-GitHub-Login: fehrenbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/fr/frink/package.nix b/pkgs/development/tcl-modules/by-name/fr/frink/package.nix

Thanks for pinging me.

Well, I don't love it. Looks like both OpenPKG and Chocolatey have Frink the language as just frink and most distros have neither, so I'm not that convinced by "bring us in line with other distros and repology". I'm not saying frink the language has a stronger claim on frink the name than frink the formatter does. I suppose the latter _is_ older. The former was here, in nixpkgs, first, though.

Are there any nixpkgs guidelines about name conflicts we should follow? I couldn't find anything with a quick search.

A counter proposal: rename frink the language to `frink-lang`, rename this to `frink-tcl`, change `frink` to print a disambiguation message when trying to install/use it. Something like this:
```nix
abort "The name `frink` is ambiguous. Use `frink-lang` or `frink-tcl`."
```
It doesn't look like either tool can claim being massively more popular than the other. This seems both neutral and helpful. Of course there could be technical reasons for this not being a viable option.
