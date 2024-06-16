From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.curl-cffi: fix version string
Date: Sun, 16 Jun 2024 18:46:36 +0000
Message-ID: <320219.rc1641947425@nixpkgs.nixlore.dev>
In-Reply-To: <320219.patch.7af35f2cc492@nixpkgs.nixlore.dev>
References: <320219@nixpkgs.nixlore.dev> <320219.patch.7af35f2cc492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320219#discussion_r1641947425
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyreqwest-impersonate/default.nix b/pkgs/development/python-modules/pyreqwest-impersonate/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    rustc
> +  ];
> +
> +  buildInputs = [ rustPlatform.bindgenHook ];
> +
> +  env.BORING_BSSL_PATH = "${boringssl-wrapper}";
> +
> +  passthru.optional-dependencies = {

```suggestion
  optional-dependencies = {
```

^There's a new-ish way to declare optional dependencies now.

Though, I'm not sure this optional dependency will be used much, but I guess we can keep it.
