From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't preserve ownership information in `defaultUnpack` hook
Date: Fri, 29 Nov 2024 09:09:39 +0000
Message-ID: <359873.rc1863195063@nixpkgs.nixlore.dev>
In-Reply-To: <359873.patch.bdac0fa35d69@nixpkgs.nixlore.dev>
References: <359873@nixpkgs.nixlore.dev> <359873.patch.bdac0fa35d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359873#discussion_r1863195063
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1211,7 +1211,7 @@ _defaultUnpack() {
>          # We can't preserve hardlinks because they may have been
>          # introduced by store optimization, which might break things
>          # in the build.
> -        cp -pr --reflink=auto -- "$fn" "$destination"
> +        cp -r --preserve=mode,timestamps --reflink=auto -- "$fn" "$destination"

I think this means the permissions of the copy will be determined by the effective umask of the destination. That should not necessarily make it nondeterministic, but it might break a few builds.
