From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Mon, 18 Aug 2025 15:07:19 +0000
Message-ID: <425040.c3197317327@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3197317327
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther thanks for thinking along - repology does seem like an interesting direction for future solutions to the notification use-case.

i found [repology's api](https://repology.org/api/v1) documents an endpoint allowing to filter by repo and project, resulting in `{}` vs non-empty JSON responses for [existing](https://repology.org/api/v1/projects/?inrepo=nix_unstable&search=lolcat) vs [non-existant](https://repology.org/api/v1/projects/?inrepo=nix_unstable&search=barfoo) packages.

while they document a rate limit of 1 second between requests, i guess it should be usable somehow, perhaps not unlike how the [PR tracker](https://nixpk.gs/pr-tracker.html) built a front-end around which branches a given PR has hit.

edit: repology [seems to](https://github.com/repology/repology-updater/blob/master/repos.d/nixos.yaml) take their info from our [`packages.json.br`](https://channels.nixos.org/nixos-unstable/packages.json.br), which maybe then seems like an interesting source for a front-end to track availability for given package names as well.

edit 2: a check one could locally automate might be using the likes of [`nix-search`](https://github.com/diamondburned/nix-search), checking for (non)-empty output on a given query.

edit 3: in retrospect, the above seem maybe more blunt than issues/PRs, so i'm not sure i really know of a better solution yet.
