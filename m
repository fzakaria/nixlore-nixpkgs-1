From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Sat, 12 Dec 2026 17:39:42 +0000
Message-ID: <598551.rc4899736350@nixpkgs.nixlore.dev>
In-Reply-To: <598551.rc4838444115@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev> <598551.rc4838444115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551#discussion_r4899736350
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/uradvd/package.nix b/pkgs/by-name/ur/uradvd/package.nix
> @@ -17,14 +17,19 @@ stdenv.mkDerivation {
> [...]
>      rev = "1e64364d323acb8c71285a6fb85d384334e7007d";
>      deepClone = true;
> -    hash = "sha256-+MDhBuCPJ/dcKw4/z4PnXXGoNomIz/0QI32XfLR6fK0=";
> +    leaveDotGit = false;
> +    hash = "sha256-/FgXd6CxOa/YAvRmGq/hVrTwYl6CSUAUmS1olaFgYn0=";
> +    postCheckout = ''
> +      make -C"$out" version | grep "Version: " | sed 's/Version: //' > "$out"/VERSION
> +      cat "$out"/VERSION

Irrelevant now that `uradvd` has been removed, but for the `p` command in `sed` to work usefully, you generally also need the `-n` argument. Looking at 31341d87e460e33b2fd5548fdfe57eac6a0b7c0e it seems you left the `grep` in, which was redundant, and left the `-n` out.

By default, `sed` prints every line once it has done processing it. If you don't want `sed` to print every line of input, e.g. because you're also using it to do `grep`'s job, that's what the `-n` does. Then `s/pattern/replacement/p` will have `sed` print only the lines that matched the pattern.
