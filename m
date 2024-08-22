From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.inotify: drop nose dependency; modernize
Date: Thu, 22 Aug 2024 14:02:22 +0000
Message-ID: <330776.rc1727123691@nixpkgs.nixlore.dev>
In-Reply-To: <330776.patch.96eb0d2cba97@nixpkgs.nixlore.dev>
References: <330776@nixpkgs.nixlore.dev> <330776.patch.96eb0d2cba97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330776#discussion_r1727123691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inotify/default.nix b/pkgs/development/python-modules/inotify/default.nix
> @@ -2,31 +2,41 @@
> [...]
> -  nativeCheckInputs = [ nose ];
> +  postPatch = ''
> +    # First is needed because assertEquals was removed in python 3.12
> +    # Second and third are needed because these are the opposite pair now for some reason
> +    substituteInPlace tests/test_inotify.py \
> +      --replace-fail "assertEquals" "assertEqual" \
> +      --replace-fail "['IN_ISDIR', 'IN_CREATE']" "['IN_CREATE', 'IN_ISDIR']" \
> +      --replace-fail "['IN_ISDIR', 'IN_DELETE']" "['IN_DELETE', 'IN_ISDIR']"

x86_64-linux seems to be racy.
