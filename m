From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roc-toolkit: 0.3.0 -> 0.4.0
Date: Sun, 23 Jun 2024 20:30:50 +0000
Message-ID: <320870.c2185315560@nixpkgs.nixlore.dev>
In-Reply-To: <320870@nixpkgs.nixlore.dev>
References: <320870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320870#issuecomment-2185315560
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like Pipewire added a compatibility patch: https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/6acfb53884c6f3936030fe43a584bfa01c27d3ea
> 
> I don't know if they plan to tag a release soon, looks like they had a release just a few days before that commit.
> 
> So, perhaps cherry pick just the Pipewire patch, instead of reverting the version bump?

I have tested patch:
```
    (fetchpatch {
      url = "https://gitlab.freedesktop.org/pipewire/pipewire/-/merge_requests/2048.patch";
      hash = "sha256-UQTWnw2fJ8Sx+eMaUmbJEFopV3HPr63v4xVtk0z3/xM=";
    })
```
`pipewire` builds but `nixosTests.installed-tests.pipewire` still fails.
I think, now I've got enough cache to do fast builds. So if you have an experiment in mind, let me know.

Logs: https://termbin.com/sbla
