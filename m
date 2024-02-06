From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.gpgme: fix build
Date: Tue, 06 Feb 2024 06:13:23 +0000
Message-ID: <281135.rc1479267759@nixpkgs.nixlore.dev>
In-Reply-To: <281135.patch.824a0de5ffcf@nixpkgs.nixlore.dev>
References: <281135@nixpkgs.nixlore.dev> <281135.patch.824a0de5ffcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281135#discussion_r1479267759
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
> @@ -22,28 +20,34 @@
> [...]
> -  outputs = [ "out" "dev" "info" ];
> -
> -  outputBin = "dev"; # gpgme-config; not so sure about gpgme-tool
> +  postPatch = ''
> +    # autoconf's beta detection requires a git repo to work
> +    # and otherwise appends -unknown to the version number used in the python package which pip stumbles upon
> +    substituteInPlace autogen.sh \
> +      --replace 'tmp="-unknown"' 'tmp=""'

```suggestion
      --replace-fail 'tmp="-unknown"' 'tmp=""'
```
