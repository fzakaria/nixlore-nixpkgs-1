From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.36.00 -> 6.36.02
Date: Fri, 11 Jul 2025 16:15:31 +0000
Message-ID: <424032.rc2201163625@nixpkgs.nixlore.dev>
In-Reply-To: <424032.rc2201114125@nixpkgs.nixlore.dev>
References: <424032@nixpkgs.nixlore.dev> <424032.rc2201114125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424032#discussion_r2201163625
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/setup-hook.sh b/pkgs/by-name/ro/root/setup-hook.sh
> @@ -1,9 +1,3 @@
> -thisroot () {
> -    source @out@/bin/thisroot.sh
> -}
> -
> -postHooks+=(thisroot)
> -

Because of this new problem:

https://github.com/root-project/root/issues/19320

Jupyter now requires the config dir to be writable, and thisroot.sh sets it to a directory in the root install tree, which is in the immutable nix store...

In any case, we don't need thisroot.sh anymore for nix! All paths are correct anyway, even for using pyroot thanks to our new root python package
