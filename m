From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc-9front: introduce package tests & do not assume /usr/bin/env and import from coreutils
Date: Tue, 07 Jan 2025 17:45:39 +0000
Message-ID: <279676.rc1905841129@nixpkgs.nixlore.dev>
In-Reply-To: <279676.patch.3e4621e5d917@nixpkgs.nixlore.dev>
References: <279676@nixpkgs.nixlore.dev> <279676.patch.3e4621e5d917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279676#discussion_r1905841129
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rc-9front/path.patch b/pkgs/by-name/rc/rc-9front/path.patch
> @@ -7,7 +7,7 @@ index 7ccbe1b..691f493 100644
>   if not {
>   	finit
>  -	if(~ $#path 0) path=(. /bin /usr/bin /usr/local/bin)
> -+	if(~ $#path 0) path=`:{/usr/bin/env echo -n $PATH}
> ++	if(~ $#path 0) path=`:{COREUTILS/bin/env echo -n $PATH}

```suggestion
+	if(~ $#path 0) path=`:{@coreutils@/bin/env echo -n $PATH}
```
It's better to use `substituteAll` here.
