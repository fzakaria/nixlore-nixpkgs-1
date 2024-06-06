From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Thu, 06 Jun 2024 11:51:55 +0000
Message-ID: <265771.rc1629377471@nixpkgs.nixlore.dev>
In-Reply-To: <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1629377471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,189 @@
> [...]
> +    owner = "SpikeHD";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-s1EQ2DcvxkPh0w3PwfNqzYDlW1vuWXsZ+WgYKO8mDMM=";
> +
> +    nativeBuildInputs = [ pnpm-lock-export ];
> +    postFetch = ''
> +      (cd $out && pnpm-lock-export --schema yarn.lock@v1)

```suggestion
      pushd $out
      pnpm-lock-export --schema yarn.lock@v1
      popd
```
I am not sure if the subshell could avoid error handling
