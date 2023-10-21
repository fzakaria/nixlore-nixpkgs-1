From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Release notes generator
Date: Sat, 21 Oct 2023 15:59:05 +0000
Message-ID: <262296.c1773839140@nixpkgs.nixlore.dev>
In-Reply-To: <262296@nixpkgs.nixlore.dev>
References: <262296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262296#issuecomment-1773839140
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the idea here is very nice, but we strongly disagree with the method. widening the release notes like this and reconstruction them with (haphazard) string concatenation is not very maintainable in the long run, and we're not entirely sure why we should place the *kind* of change before the *changed thing*?

instead we'd propose to make release notes a new module meta attribute (alongside `meta.docs`) and integrate more with nixos-render-docs (that's why we have a special tool: to hack it as needed!).  nixpkgs changes can be put into a placeholder module used only in the docs build, and historic changelogs can be archived when modules are deleted.
