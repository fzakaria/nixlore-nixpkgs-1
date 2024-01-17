From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poptracker: init at 0.25.7
Date: Wed, 17 Jan 2024 04:21:24 +0000
Message-ID: <280039.rc1454546719@nixpkgs.nixlore.dev>
In-Reply-To: <280039.patch.33182b1d7316@nixpkgs.nixlore.dev>
References: <280039@nixpkgs.nixlore.dev> <280039.patch.33182b1d7316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280039#discussion_r1454546719
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poptracker/package.nix b/pkgs/by-name/po/poptracker/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  checkFlags = [
> +    "CONF=RELEASE"
> +    "VERSION=v${finalAttrs.version}"
> +  ];

It looks like the checks try to write to `$HOME` which points to a nonexistent directory. if a writable directory is needed, typically people will do:
```nix
preCheck = ''
  export HOME="$(mktemp -d)"
'';
```

even with HOME pointing to a writable location it seems that the tests require network access, which does not exist in the build sandbox, so the http connections fail but the test still oddly succeeds. even with a bogus home directory the tests succeeded -- i wonder if it is even possible to get a non-zero exit value running the tests.
