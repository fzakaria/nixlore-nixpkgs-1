From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [gnome] updates and fixes for gnome 47 and gcc 14
Date: Thu, 19 Sep 2024 23:31:24 +0000
Message-ID: <343127.c2362372942@nixpkgs.nixlore.dev>
In-Reply-To: <343127@nixpkgs.nixlore.dev>
References: <343127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343127#issuecomment-2362372942
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, usually I generate the commits in this way so it can contain the diff url like https://gitlab.gnome.org/GNOME/libdex/-/compare/0.7.1...0.8.0.

```bash
# Update everything that uses gnome-update-script
nix-shell maintainers/scripts/update.nix --arg predicate '(path: pkg: pkg.updateScript.name or null == "gnome-update-script")' --argstr keep-going true --argstr commit true --argstr max-workers 3

# Optional, for some reasons "→" is preferred in GNOME packages
export GIT_EDITOR="sed 's/->/→/' -i"
export GIT_SEQUENCE_EDITOR="sed 's/^pick /reword /' -i"
git rebase $base_commit -i
unset GIT_EDITOR
unset GIT_SEQUENCE_EDITOR
```

**(I will take care of the merge)**
