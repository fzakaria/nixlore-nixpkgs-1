From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Wed, 24 Jul 2024 23:15:08 +0000
Message-ID: <318226.rc1690568770@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1690308644@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1690308644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1690568770
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/000-nixpkgs-disable-bin-prefix.diff b/pkgs/by-name/cm/cmake/000-nixpkgs-disable-bin-prefix.diff
> @@ -0,0 +1,36 @@
> +diff --git a/Source/cmSearchPath.cxx b/Source/cmSearchPath.cxx

it does not work because it ignores the directories in PATH in addition to CMAKE_PREFIX_PATH. I think my first attempt was when we add a directory to CMAKE_PREFIX_PATH i added `dir/bin` to CMAKE_IGNORE_PATH. That has issues if the directory is also in the PATH. Then I thought i could just take the difference of CMAKE_PREFIX_PATH + bin - PATH and ignore that. But then that can change the lookup order. In the case of zig / castxml I think that the compiler wrapper needed to come first but there were still binaries that were required in the llvm directory that also contained the unwrapped compiler. so both directories were needed and preserving the order was important.

so your suggestion, which i think is to say ignore everything in CMAKE_PREFIX_PATH then build a PATH with aliases  seems like it would work. However, it would still have the issue @emilazy brought up about finding binaries outside of the bin directory, like share and lib, ~but i suppose those could be enumerated and just added to CMAKE_IGNORE_PATH as well.~

~though, i suppose we could use my previous, non cmake change, and just add `share` `lib` etc to the CMAKE_IGNORE_PATH too. I do prefer cmake patch because of it's simplicity and we don't need to enumerate all paths that cmake searches long hand and it seems exactly what we want. the downside is that we need to maintain a patch that changes cmake behavior.~
