From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Wed, 24 Jul 2024 01:58:57 +0000
Message-ID: <318226.rc1689011558@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1689000052@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1689000052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1689011558
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh

nixpkgs will move lib64 to lib. not sure about the others. when leaving out the lib32/64/x64 out of the search paths i reasoned that if they were required then the nixpkgs package was broken as it should just be installing things into lib.

i did have a version of this change where i just patched cmake so that it didn't search for bin in CMAKE_PREFIX_PATH but i opted to revert it and go the setup-hook route as changing the cmake behavior, while is what we want for builds within nixpkgs, is not what is wanted for builds using nixpkgs cmake not in nixpkgs.

thanks for looking at this and for the comments.
