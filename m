From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {stdenv,ninja}: add support for `NIX_LOAD_LIMIT`
Date: Fri, 02 Aug 2024 22:13:29 +0000
Message-ID: <328677.rc1702365140@nixpkgs.nixlore.dev>
In-Reply-To: <328677.patch.f76f312b9c4f@nixpkgs.nixlore.dev>
References: <328677@nixpkgs.nixlore.dev> <328677.patch.f76f312b9c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328677#discussion_r1702365140
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/ninja/setup-hook.sh b/pkgs/by-name/ni/ninja/setup-hook.sh
> @@ -10,6 +10,7 @@ ninjaBuildPhase() {
>  
>      local flagsArray=(
>          -j$buildCores
> +        ${NIX_LOAD_LIMIT:+-l${NIX_LOAD_LIMIT}}

From `ninja --help`:

```
-l N     do not start new jobs if the load average is greater than N
```
