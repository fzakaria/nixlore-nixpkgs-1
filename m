From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2gokdriveclient: init at 0.0.0.1-unstable-2025-09-10
Date: Tue, 13 May 2025 10:47:29 +0000
Message-ID: <400046.rc2086516057@nixpkgs.nixlore.dev>
In-Reply-To: <400046.patch.840f68ebe868@nixpkgs.nixlore.dev>
References: <400046@nixpkgs.nixlore.dev> <400046.patch.840f68ebe868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400046#discussion_r2086516057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/x2gokdriveclient/default.nix b/pkgs/applications/networking/remote/x2gokdriveclient/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace-warn "SHELL=/bin/bash" "SHELL=$SHELL" \
> +      --replace-warn "MAKEOVERRIDES" "NOMAKEOVERRIDES " \
> +      --replace-warn ".MAKEFLAGS" ".NOFLAGS " \
> +      --replace-warn "qmake" "${qtbase.dev}/bin/qmake" \
> +      --replace-warn "-o root -g root" ""

```suggestion
      --replace-fail "SHELL=/bin/bash" "SHELL=$SHELL" \
      --replace-fail "MAKEOVERRIDES" "NOMAKEOVERRIDES " \
      --replace-fail ".MAKEFLAGS" ".NOFLAGS " \
      --replace-fail "qmake" "${qtbase.dev}/bin/qmake" \
      --replace-fail "-o root -g root" ""
```
we want to fail when those no longer match on an update to notice changes early and loud
