From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mkYarnPackage`: run `yarn --offline build` in `buildPhase`? Also, avoid IFD when `packageJSON = src + "/package.json"`
Date: Mon, 18 Mar 2024 09:55:25 +0000
Message-ID: <296856.c2003391175@nixpkgs.nixlore.dev>
In-Reply-To: <296856@nixpkgs.nixlore.dev>
References: <296856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296856#issuecomment-2003391175
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildNpmPackage does not deal with package.json during eval-time, which also means it can not automatically determine a package version and pname. Basically, for buildNpmPackage the entire npm build tree is invisible to nix (and also npm thinks it's running in a more normal environment), while mkYarnPackage creates lots of small derivations.
The UX is so different because mkYarnPackage was originally made for a very different purpose (which is, being used outside of nixpkgs with as little as possible config, just throwing an mkYarnPackage into a project that already has package.json and yarn.lock in its repo was supposed to "just work", but of course there is no IFD limitations in this environment).
