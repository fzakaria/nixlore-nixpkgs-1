From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd.sys (OpenBSD kernel): init
Date: Fri, 08 Nov 2024 16:09:40 +0000
Message-ID: <353935.rc1834644107@nixpkgs.nixlore.dev>
In-Reply-To: <353935.patch.d48f526db36c@nixpkgs.nixlore.dev>
References: <353935@nixpkgs.nixlore.dev> <353935.patch.d48f526db36c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353935#discussion_r1834644107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/compatHook/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/compatHook/package.nix
> @@ -0,0 +1,13 @@
> [...]
> +  compat,
> +}:
> +
> +makeSetupHook {
> +  name = "openbsd-compat-hook";
> +  substitutions = {
> +    compat = "${compat}";
> +    suffixSalt = stdenv.cc.suffixSalt;

```suggestion
    inherit (stdenv.cc) suffixSalt;
```
