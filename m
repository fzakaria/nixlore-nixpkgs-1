From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] xorg.*: add licensing information
Date: Thu, 27 Jun 2024 14:39:43 +0000
Message-ID: <322521.rc1657264379@nixpkgs.nixlore.dev>
In-Reply-To: <322521.rc1655248253@nixpkgs.nixlore.dev>
References: <322521@nixpkgs.nixlore.dev> <322521.rc1655248253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322521#discussion_r1657264379
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -1,109 +1,725 @@
> [...]
> +        # quite a few files carry this copyright notice:
> +        # > (c) Copyright 1995 FUJITSU LIMITED
> +        # > This is source code modified by FUJITSU LIMITED under the Joint
> +        # > Development Agreement for the CDE/Motif PST.
> +        # commit 5e7d589697755a70fb22d85c6a1ae82b39843e53 removes 2 files
> +        # with the same copyright notice and states:
> +        # > This is unpublished proprietary source code of FUJITSU LIMITED
> +        unfree

The removed Fujitsu files have the following copyright notice:

```
XCOMM Copyright 1995 by FUJITSU LIMITED
XCOMM This is source code modified by FUJITSU LIMITED under the Joint
XCOMM Development Agreement for the CDEnext PST.
XCOMM This is unpublished proprietary source code of FUJITSU LIMITED
```

The ones still present in the libX11 tree have this one:

```
 * Copyright 1995 by FUJITSU LIMITED
 * This is source code modified by FUJITSU LIMITED under the Joint
 * Development Agreement for the CDE/Motif PST.
```

This differs both in omitting the questioned “This is unpublished proprietary source code of FUJITSU LIMITED” notice and in the name of the cited Joint Development Agreement (though presumably there is some relation). I checked a few files with these notices and they all were in files that already contained FOSS licence terms attached to a Toshiba copyright notice (perhaps their partner in the Joint Development Agreement?). Therefore, I believe they function as simple notices of Fujitsu’s copyright in the files, rather than being indications of a lack of accompanying copyright licence. I don’t think there is any reason to believe that this code is non‐free, but I would again suggest raising it with upstream first if you have concerns about it.
