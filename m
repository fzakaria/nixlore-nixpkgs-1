From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvAdapters.useLibsFrom: use targetStdenv.cc.override
Date: Wed, 20 Mar 2024 11:19:19 +0000
Message-ID: <281371.rc1531905971@nixpkgs.nixlore.dev>
In-Reply-To: <281371.patch.e871fcf85965@nixpkgs.nixlore.dev>
References: <281371@nixpkgs.nixlore.dev> <281371.patch.e871fcf85965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281371#discussion_r1531905971
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -237,14 +237,13 @@ rec {
> [...]
>        ccForLibs = modelStdenv.cc.cc;
> -      cc = pkgs.wrapCCWith {
> -        /* NOTE: cc.cc is the unwrapped compiler. Should we respect the old
> -         * wrapper instead? */
> -        cc = targetStdenv.cc.cc;
> -
> +      /* NOTE(@connorbaker):
> +       * This assumes targetStdenv.cc is a wrapped stdenv. */

```suggestion
       * This assumes targetStdenv.cc is a cc-wrapper. */
```
