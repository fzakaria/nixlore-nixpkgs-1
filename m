From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rerun-sdk: fix -liconv on darwin
Date: Sat, 30 Mar 2024 20:49:08 +0000
Message-ID: <300142.rc1545494833@nixpkgs.nixlore.dev>
In-Reply-To: <300142.patch.b646f53a2401@nixpkgs.nixlore.dev>
References: <300142@nixpkgs.nixlore.dev> <300142.patch.b646f53a2401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300142#discussion_r1545494833
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rerun-sdk/default.nix b/pkgs/development/python-modules/rerun-sdk/default.nix
> @@ -12,6 +12,7 @@
>    typing-extensions,
>    pytestCheckHook,
>    python,
> +  iconv,

```suggestion
  libiconv,
```

I wonder why there is an `iconv` in `all-packages.nix`, but I think it's much more common to use `libiconv` in Nixpkgs.
