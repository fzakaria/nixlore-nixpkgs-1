From: "coderofsalvation" <coderofsalvation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Fri, 28 Feb 2025 12:33:46 +0000
Message-ID: <375328.rc1975339262@nixpkgs.nixlore.dev>
In-Reply-To: <375328.rc1975246741@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.rc1975246741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1975339262
X-GitHub-Login: coderofsalvation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  src = fetchFromGitea {
> +    fetchSubmodules = true;
> +    domain = "codeberg.org";
> +    owner = "xrsh";
> +    repo = "xrsh";
> +    url = "https://codeberg.org/xrsh/xrsh.git";
> +    rev = "435ac2fc51d5966a86607bb5ede3661a210157d4";
> +    hash = "sha256-g+YxeExomlWHF7suzlPjUlZe6eXa9MPA10bCoifQO1I=";

OK I've updated the hash to the suggested one. 
Not sure why `nix-prefetch-git` literally gave me that hash:

```
$ nix-prefetch-git https://codeberg.org/xrsh/xrsh.git
Initialized empty Git repository in /tmp/git-checkout-tmp-ddxbUO1v/xrsh/.git/
remote: Enumerating objects: 75, done.
remote: Counting objects: 100% (75/75), done.
remote: Compressing objects: 100% (59/59), done.
remote: Total 75 (delta 5), reused 38 (delta 3), pack-reused 0 (from 0)
Unpacking objects: 100% (75/75), 21.45 MiB | 6.44 MiB/s, done.
From https://codeberg.org/xrsh/xrsh
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...

git revision is 435ac2fc51d5966a86607bb5ede3661a210157d4
path is /nix/store/ndgj8358z9rrvd2c986vlsasbkd0h9yy-xrsh
git human-readable version is -- none --
Commit date is 2025-02-21 16:03:10 +0100
hash is 0livs0ks5hj6sz0c7x6swplmwmjjwd9wwbmv2y3mb6k89iw33rl3
{
  "url": "https://codeberg.org/xrsh/xrsh.git",
  "rev": "435ac2fc51d5966a86607bb5ede3661a210157d4",
  "date": "2025-02-21T16:03:10+01:00",
  "path": "/nix/store/ndgj8358z9rrvd2c986vlsasbkd0h9yy-xrsh",
  "sha256": "0livs0ks5hj6sz0c7x6swplmwmjjwd9wwbmv2y3mb6k89iw33rl3",
  "hash": "sha256-g+YxeExomlWHF7suzlPjUlZe6eXa9MPA10bCoifQO1I=",
  "fetchLFS": false,
  "fetchSubmodules": false,
  "deepClone": false,
  "leaveDotGit": false
}
```

> UPDATE: adding `--fetch-modules` gives the right sha256
