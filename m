From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forgejo: refactor to ease overriding
Date: Fri, 06 Sep 2024 13:02:15 +0000
Message-ID: <340059.r2286218617@nixpkgs.nixlore.dev>
In-Reply-To: <340059@nixpkgs.nixlore.dev>
References: <340059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340059#pullrequestreview-2286218617
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Except for the npmdepsHash, you can use standard overrideAttrs for this without any changes. Extra dependencies should be added to the service/environment or you could rewrap forgejo, which has the benefit of not forcing an entire package rebuild when changed on your end.

```
forgejo = inputs'.nixpkgs-unstable.legacyPackages.forgejo.overrideAttrs (old: {
  name = "someother";
  src = pkgs.fetchFromGitea {
    domain = "codeberg.org";
    owner = "nobodyinperson";
    repo = "forgejo-aneksajo";
    ...
  };
});
```

nixfmt changes should not be included regardless.
