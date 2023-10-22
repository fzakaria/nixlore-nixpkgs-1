From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Release notes generator
Date: Sun, 22 Oct 2023 14:18:00 +0000
Message-ID: <262296.c1774107448@nixpkgs.nixlore.dev>
In-Reply-To: <262296@nixpkgs.nixlore.dev>
References: <262296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262296#issuecomment-1774107448
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still have some checks to do so the change can be applied seamlessly, hence the lack of overview in the PR description. The reason I went with this approach is because I received feedback from contributors stating that they didn't want to deal with release notes merges from unrelated changes, hence the splitting into separate files that get concatenated.

> widening the release notes like this and reconstruction them with (haphazard) string concatenation 

Why is the concatenation haphazardous? I don't follow here. The current state of release notes is a collection of list entries, which can be enforced as a format need be.

> is not very maintainable in the long run, 

Agreed, this is a temporary change to enable editing changes in the release notes. The generation should be more automated as you suggest later and I planned to keep working on further automation that would decouple the actual content generation (provided by contributors) from the rendering/editing (coordinated by the release editor, a role I'm filling for this release).

> and we're not entirely sure why we should place the _kind_ of change before the _changed thing_?

I don't understand what you mean here.

> instead we'd propose to make release notes a new module meta attribute (alongside `meta.docs`) and integrate more with nixos-render-docs (that's why we have a special tool: to hack it as needed!). nixpkgs changes can be put into a placeholder module used only in the docs build, and historic changelogs can be archived when modules are deleted.

This is very valuable feedback, I can explore this further for incoming automations and I'd like to coordinate with you about this topic. 

PS: Please, bear in mind that I decided to start working in some kind of practical splitting of notes after I tried to merge some readability improvements on #260467 and receiving feedback from contributors.
