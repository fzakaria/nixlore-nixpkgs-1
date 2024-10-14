From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadps4: init at 0.3.0-unstable-2024-10-13
Date: Mon, 14 Oct 2024 18:33:30 +0000
Message-ID: <340215.rc1799936290@nixpkgs.nixlore.dev>
In-Reply-To: <340215.patch.7a30e57ad207@nixpkgs.nixlore.dev>
References: <340215@nixpkgs.nixlore.dev> <340215.patch.7a30e57ad207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340215#discussion_r1799936290
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +    tagFormat = "v.*";
> +    tagPrefix = "v.";
> +  };
> +
> +  meta = {
> +    description = "Early in development PS4 emulator";
> +    homepage = "https://github.com/shadps4-emu/shadPS4";
> +    license = lib.licenses.gpl2Only;

Source seems to have thorough (although not perfectly consistent) license annotations, so:

```
↪ grep -ri 'SPDX-License-Identifier' | cut -d':' -f2- | sort | uniq
SPDX-License-Identifier = "BSD-3-Clause"
// SPDX-License-Identifier: BSD-3-Clause AND GPL-2.0-or-later
SPDX-License-Identifier = "BSL-1.0"
// SPDX-License-Identifier: CC0-1.0
SPDX-License-Identifier = "CC0-1.0"
             SPDX-License-Identifier: GPL-2.0-or-later -->
         SPDX-License-Identifier: GPL-2.0-or-later -->
     SPDX-License-Identifier: GPL-2.0-or-later -->
# SPDX-License-Identifier: GPL-2.0-or-later
//  SPDX-License-Identifier: GPL-2.0-or-later
// SPDX-License-Identifier: GPL-2.0-or-later
// SPDX-License-Identifier: GPL-2.0-or-later
SPDX-License-Identifier = "GPL-2.0-or-later"
SPDX-License-Identifier: GPL-2.0-or-later
//  SPDX-License-Identifier: MIT
SPDX-License-Identifier = "MIT"
SPDX-License-Identifier = "OFL-1.1"
```

All `GPL-2.0` occurrences are also `-or-later`, so `gpl2Plus` is *more* correct I think.

```suggestion
    license = lib.licenses.gpl2Plus;
```
