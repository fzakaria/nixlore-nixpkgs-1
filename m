From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyanrip: 0.9.0 -> 0.9.2
Date: Tue, 21 Nov 2023 10:10:49 +0000
Message-ID: <268459.rc1400334197@nixpkgs.nixlore.dev>
In-Reply-To: <268459.patch.b021130d477f@nixpkgs.nixlore.dev>
References: <268459@nixpkgs.nixlore.dev> <268459.patch.b021130d477f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268459#discussion_r1400334197
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyanrip/package.nix b/pkgs/by-name/cy/cyanrip/package.nix
> @@ -10,19 +10,30 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "cyanreg";
> -    repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-gH/rWTRYX10Q2Y9oSaMu0bOy3SMbcSNmH3dkXHFAw90";
> +    repo = finalAttrs.pname;
> +    rev = "v${finalAttrs.version}";

```suggestion
    repo = pname;
    rev = "v${finalAttrs.version}";
```
appending pname surely should not change the download repo

also changing version here will have no effect until the hash is also changed
