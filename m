From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] calibre: build it from git source instead of tarball
Date: Mon, 19 Feb 2024 05:08:27 +0000
Message-ID: <289684.c1951706435@nixpkgs.nixlore.dev>
In-Reply-To: <289684@nixpkgs.nixlore.dev>
References: <289684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289684#issuecomment-1951706435
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The whole point is:
> 
>   * As long as we need to patch the git source, we need to re-run the bootstrap _anyway_.
> 
>   * The bootstrap is highly non-reproducible as it pulls un-versioned stuff from the internet.
> 
>   * In nix, random pulls from the internet have to be isolated out and pinned to be reproducible.

As a major contributor to calibre who has expended vast effort into improving calibre's build system *specifically*, and done so because I want to make it be better able to be packaged in Linux distros:

You are incorrect on all points.

For your first point, you're incorrect, you don't have to run bootstrap ever. I attempted to inform @wrvsrx in the linked upstream PR, but I was ignored and instead this patch is applied to NixOS which modifies the calibre build system.

For your second point, the bootstrap is NOT highly non-reproducible, since I extensively reworked the upstream build system to make it merely "minimally non-reproducible".

For your third point, it is a red herring because nix doesn't have to do random pulls from the internet if you use the non-git source.

> in this case, yes, nix intentionally make things harder, but it does so for good reasons: reproducibility.

No, the good reason is a misconception.
