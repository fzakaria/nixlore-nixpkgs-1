From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadps4: init at 0.3.0-unstable-2024-10-13
Date: Sun, 13 Oct 2024 13:24:43 +0000
Message-ID: <340215.c2408979305@nixpkgs.nixlore.dev>
In-Reply-To: <340215@nixpkgs.nixlore.dev>
References: <340215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340215#issuecomment-2408979305
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want, you can add an update script.

```nix
passthru.updateScript = unstableGitUpdater {
  tagPrefix = "v";
};
```

Should make it trivial for anyone to make a bump (`nix-shell maintainers/scripts/update.nix --argstr package shadps4`), and @r-ryantm will automatically generate bump PRs whenever it runs the update script and the bumped build passes (which can happen *abit too frequently* on unstable packages with active upstreams like this, so should maybe [opt out of the auto-updates in case the spam bothers you](https://github.com/NixOS/nixpkgs/blob/80792e6e0103e99fd2f1d53e32dc7c90628352d1/pkgs/development/compilers/open-watcom/v2.nix#L15)).

(I'll give this another review later today, not on an x86_64 machine right now)
