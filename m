From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin: alias to librewolf
Date: Sat, 14 Jun 2025 15:16:09 +0000
Message-ID: <416711.c2972827297@nixpkgs.nixlore.dev>
In-Reply-To: <416711@nixpkgs.nixlore.dev>
References: <416711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416711#issuecomment-2972827297
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not against this change. However, there is a couple things to consider.

Crucially, the source build of `librewolf` is currently somewhat tortured. It uses a bash loop to apply patches, for instance. And it inherits firefox patches (which is good for security, but bad if patches interfere). While the bin version is not actually something i would recommend to users, it is somewhat reasonable to sanity-check the source build. Specifically, cross-referencing whether bugs are present and whether LW-exclusive features work correctly. It has happened more than once patches to LW silently failed to apply.

I will *not* block this change. I think it does improve user security. I will however note we might want to improve the LW source build to be a bit less fragile.
