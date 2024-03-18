From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mkYarnPackage`: run `yarn --offline build` in `buildPhase`? Also, avoid IFD when `packageJSON = src + "/package.json"`
Date: Mon, 18 Mar 2024 09:35:18 +0000
Message-ID: <296856.c2003335012@nixpkgs.nixlore.dev>
In-Reply-To: <296856@nixpkgs.nixlore.dev>
References: <296856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296856#issuecomment-2003335012
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got mkYarnPackage together with yarn2nix merged years ago. It was controversial, and nowadays I see it as a mistake, but it was the best/only tool available at the time.

Now we also have fetchYarnDeps (which is output-compatible with yarn2nix, so it can be used with mkYarnPackage and any successor).
The hooks would be differentiated by yarnConfigHook / yarnBuildHook / ..., just like the npm ones (and for packages which need all hooks there can be a new buildYarnPackage, but I really don't care about that).
