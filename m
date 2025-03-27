From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.setuptools-scm: roll back tomli for < 3.11 support
Date: Thu, 27 Mar 2025 10:22:05 +0000
Message-ID: <393122.rc2016168603@nixpkgs.nixlore.dev>
In-Reply-To: <393122.patch.30c407a961bd@nixpkgs.nixlore.dev>
References: <393122@nixpkgs.nixlore.dev> <393122.patch.30c407a961bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393122#discussion_r2016168603
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-scm/default.nix b/pkgs/development/python-modules/setuptools-scm/default.nix
> @@ -17,6 +18,19 @@
>    rich,
>  }:
>  
> +let

```suggestion
# Override tomli version as specified upstream https://github.com/pypa/setuptools-scm/blob/main/pyproject.toml
# Remove once fixed upstream.
let
```
(Though I still think the postPatch solution would be better, this approach is also okay.)
