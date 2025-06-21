From: "ArchercatNEO" <ArchercatNEO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {python313Packages.pyliblo,raysession}: drop
Date: Sat, 21 Jun 2025 08:34:58 +0000
Message-ID: <418499.c2993462556@nixpkgs.nixlore.dev>
In-Reply-To: <418499@nixpkgs.nixlore.dev>
References: <418499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418499#issuecomment-2993462556
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/389149 is a pyliblo compilation failure. The error is that cython_0 is too old to be supported with python 3.13.  The primary issue is not with raysession, it is with pyliblo.

As far as I can tell there are 3 options
* Drop pyliblo (this PR), it's unmaintained for 10 years and fails to build with modern python tooling. This also means dealing with the 2 apps that depend on it (carla and raysession). Carla only optionally depends on pyliblo so it can stay. Raysession has required dependency on pyliblo so dropping pyliblo also means dropping raysession
* Package the fork https://github.com/gesellkammer/pyliblo3 which does work with python 3.13 and patch carla to use it. Raysession already supports using the fork so no patch is needed (beyond just renaming the package). It is reputable, Debian packages it and there's mention of it in both raysession and carla. This would not fix raysession completely as there is still the `cgitb` error which requires pinning raysession to python 3.12
* Pin pyliblo to python 3.12 which still supports the cython_0 version which it requires. This is the only option I haven't verified works. It would fix the build failure but raysession would still need to be pinned to python 3.12 now both because of `cgitb` but also because of pyliblo being pinned to python 3.12

In the matrix we discussed 1 and 2. Initially we favoured the fork but then the runtime error in raysession gave some evidence that it is unused since there's no issue saying it doesn't work. Raysession having an unrelated error gave some support to dropping pyliblo and raysession entirely but it is not the primary error we are trying to address.

I imagine you'd favour approach 2 then? Or maybe there's a different approach to fixing pyliblo I didn't think of?
