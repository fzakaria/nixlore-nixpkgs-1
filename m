From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc-9front: introduce package tests & do not assume /usr/bin/env and import from coreutils
Date: Tue, 07 Jan 2025 23:17:17 +0000
Message-ID: <279676.rc1906147590@nixpkgs.nixlore.dev>
In-Reply-To: <279676.patch.3e4621e5d917@nixpkgs.nixlore.dev>
References: <279676@nixpkgs.nixlore.dev> <279676.patch.3e4621e5d917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279676#discussion_r1906147590
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rc-9front/package.nix b/pkgs/by-name/rc/rc-9front/package.nix
> @@ -42,15 +53,28 @@ stdenv.mkDerivation {
>    passthru = {
>      shellPath = "/bin/rc";
>      updateScript = unstableGitUpdater { shallowClone = false; };
> +    tests = {
> +      simple = runCommand "rc-test" { } ''
> +        ${rc-9front}/bin/rc -c 'nl=`{echo} && \

```suggestion
        ${lib.getExe rc-9front} -c 'nl=`{echo} && \
```
