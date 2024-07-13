From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix pname misuse, part 1
Date: Sat, 13 Jul 2024 01:59:44 +0000
Message-ID: <326683.rc1676676407@nixpkgs.nixlore.dev>
In-Reply-To: <326683.rc1676654820@nixpkgs.nixlore.dev>
References: <326683@nixpkgs.nixlore.dev> <326683.rc1676654820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326683#discussion_r1676676407
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/orbitron/default.nix b/pkgs/data/fonts/orbitron/default.nix
> @@ -6,7 +6,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>    src = fetchFromGitHub {
>      owner = "theleagueof";
> -    repo = finalAttrs.pname;

Good point, cleaned them up with

```
sed -i 's/(finalAttrs: {/{/;s/^})$/}/' $(rg -c finalAttrs $(git diff @{^^^,} --name-only) | rg ':1$' | sed 's/:1$//')
```

I didn't touch the whole tree since the regex would need tweaking for edge cases
