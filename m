From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Tue, 09 Jul 2024 01:07:52 +0000
Message-ID: <307880.rc1669507498@nixpkgs.nixlore.dev>
In-Reply-To: <307880.patch.3a545f673ecb@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.patch.3a545f673ecb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1669507498
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/0001-Support-setting-an-upper-bound-on-versions.patch b/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/0001-Support-setting-an-upper-bound-on-versions.patch
> @@ -0,0 +1,249 @@
> [...]
> ++
> ++    parts = ver.split(".")
> ++    if len(parts) == 1:
> ++        return int(parts[0]), 0, 0
> ++    elif len(parts) == 2:
> ++        return int(parts[0]), int(parts[1]), 0
> ++    else:
> ++        return tuple(map(int, parts))

```suggestion
+    return (tuple(map(int, ver.split("."))) + (0, 0))[:3]
```
