From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-doctr[torch]: init at 0.7.0
Date: Mon, 20 Nov 2023 22:50:41 +0000
Message-ID: <268285.rc1399841554@nixpkgs.nixlore.dev>
In-Reply-To: <268285.patch.46d67ee6b203@nixpkgs.nixlore.dev>
References: <268285@nixpkgs.nixlore.dev> <268285.patch.46d67ee6b203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268285#discussion_r1399841554
X-GitHub-Login: mara004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-doctr/pypdfium2-get-binaries.patch b/pkgs/development/python-modules/python-doctr/pypdfium2-get-binaries.patch
> @@ -0,0 +1,106 @@
> [...]
> ++        # can be found using 
> ++        # git ls-remote --sort -version:refname --tags https://chromium.googlesource.com/chromium/src '*.*.*.0' | awk -F '/' '{print $NF}' | grep $NixHardcodedVersion
> ++        # where the minor shoud match the NixHardcodedVersion
> ++        # after which a dict is returned
> ++        PdfiumVerTuple = namedtuple("PdfiumVerTuple", ["build", "major", "minor", "patch"])
> ++
> ++        # Simulate a return value for full_ver
> ++        full_ver = PdfiumVerTuple(build=121, major=0, minor=NixHardcodedVersion, patch=0)

FWIW `cls.scheme()` provides that definition already. In general, redefining types can cause confusion if there were any type checks.
