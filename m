From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Expose some additional nixosModules
Date: Fri, 17 May 2024 15:23:35 +0000
Message-ID: <261660.r2063660795@nixpkgs.nixlore.dev>
In-Reply-To: <261660@nixpkgs.nixlore.dev>
References: <261660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261660#pullrequestreview-2063660795
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I like the idea, but we have some work to do before we make these modules official.

These modules are already loaded by NixOS, so the use case they serve is either
- for disabling
  - in these cases: not feasible, unless replaced by equivalent module
    - a very minor use case, for which it's fine or preferable to just use the paths
- publish for use by other projects
  - your use case

Publishing modules as attributes will come with some expectations that aren't met. Currently they don't have a well defined scope. Rather, they're quite arbitrary sets of implementation details. (And if you're ok with relying on implementation details, that's what file paths are for)

More concretely, because they haven't been developed as "stand alone" modules, they have problems, at least some of which I've highlighted in the file comments.
I think they're significant problems and I wouldn't be comfortable suggesting that others use it, and make all the other Nixpkgs maintainers half-responsible for those problems.

Before we make any module public, I think they should have the following:
- Designated maintainers
  - Maybe not using `meta.maintainers`, because the module that declares that is optional; it would be an unnecessary constraint on module system applications that want to use these modules. A comment or CODEOWNERS entry would be sufficient.
- Unit tests, i.e. that don't load NixOS
- Independent documentation. Could be included in the Nixpkgs manual, but must not rely on NixOS for its context.
