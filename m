From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: add patches for GCC 14 and Boost 1.86
Date: Thu, 02 Jan 2025 18:05:55 +0000
Message-ID: <370304.rc1901131111@nixpkgs.nixlore.dev>
In-Reply-To: <370304.rc1901111390@nixpkgs.nixlore.dev>
References: <370304@nixpkgs.nixlore.dev> <370304.rc1901111390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370304#discussion_r1901131111
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -358,6 +358,26 @@ rec {
>          stripLen = 1;
>          extraPrefix = "src/s3select/";
>        })
> +
> +      (fetchpatch2 {

`fetchpatch2` uses a newer `patchutils` version that can handle things like file renames but is worse in other respects. In particular, it doesn’t filter out the `index f6ef9878daee7..a5d63c372977a 100644` lines as `fetchpatch` does, and these are actually nondeterministic because GitHub uses larger commit hash prefixes as the repository grows by default. So you can either use `fetchpatch` and renames don’t work, or use `fetchpatch2` and you have to specify `?full_index=1` for determinism. It sucks. Upstream apparently doesn’t really care about the Git patch format. See https://github.com/NixOS/nixpkgs/issues/266556 for a bunch of issues; someone needs to write a new patch filter that actually gets all the details right so we can have a `fetchpatch3` without compromises, but I’m procrastinating on the task.

I used to think `fetchpatch2` was better but given the `index` issue `fetchpatch` is better unless you need the additional functionality. I stuck to `fetchpatch2` here because the existing patch already used it.
