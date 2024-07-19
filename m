From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacswiki snippets: cleanup
Date: Fri, 19 Jul 2024 06:07:50 +0000
Message-ID: <328074.rc1683846650@nixpkgs.nixlore.dev>
In-Reply-To: <328074.rc1682047311@nixpkgs.nixlore.dev>
References: <328074@nixpkgs.nixlore.dev> <328074.rc1682047311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328074#discussion_r1683846650
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -7,6 +7,8 @@ in
>  {
>    inherit (pkgs) emacspeak;
>  
> +  emacswiki = callPackage ./manual-packages/emacswiki { };

> Technically the source is the Emacswiki git repo.

I still do not see the benefit of `inherit (emacswiki) version src;` over

```nix
  src = fetchurl {
    url = "https://raw.githubusercontent.com/emacsmirror/emacswiki.org/185fdc34fb1e02b43759ad933d3ee5646b0e78f8/control-lock.el";
    hash = "sha256-JCrmS3FSGDHSR+eAR0X/uO0nAgd3TUmFxwEVH5+KV+4=";
  };
```

> the Emacswiki can be kept frozen - their snippets are not being updated since decades.

Not sure what you mean, but `emacswiki.src` is updated frequently. See https://github.com/emacsmirror/emacswiki.org/commits/master/ .

---

> To be honest I believe those packages should not be distributed by Nixpkgs.
> They were removed from MELPA a long time ago because they were reputed insecure by design (anyone can edit a wiki). 

IIUC, MELPA does not have a maintainer role for each of its packages.  It just build and publish a package when there is a new version (snapshot or release).  In this model, the code on wiki is indeed insecure.

Nixpkgs is different, we have `meta.maintainers` for each package.  In this model, the code on wiki is secure (or less insecure).

Packages with an empty `meta.maintainers` can be removed or mark as insecure (with `meta.knownVulnerabilities`).  They can be added back if someone becomes its maintainer.

> Well, a somewhat hacky approach would be create GitHub repos for these snippets, at least the ones we want to keep on Nixpkgs. They can be easily extracted from EmacsWiki github.

There is no benefit of just fetching wiki packages from another source.  What matters is maintenance which is the job of `meta.maintainers`.

The `emacswiki = callPackage ./manual-packages/emacswiki { };` and `inherit (emacswiki) version src;` pattern actually makes wiki packages in Nixpkgs less secure because their maintainer cannot control `src`.
