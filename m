From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add overview information for redirects checks
Date: Fri, 09 May 2025 22:00:45 +0000
Message-ID: <405649.rc2082555428@nixpkgs.nixlore.dev>
In-Reply-To: <405649.patch.fbcd74372cee@nixpkgs.nixlore.dev>
References: <405649@nixpkgs.nixlore.dev> <405649.patch.fbcd74372cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405649#discussion_r2082555428
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -42,7 +42,19 @@ It is a daemon, that:
> [...]
>  3. opens the manual in the default browser
>  
> -### Testing redirects
> +### Redirects check
> +
> +In order to improve the reading experience of the manuals, since [PR 353513](https://github.com/NixOS/nixpkgs/pull/353513), documentation anchors are checked in CI so that they always redirect to a relevant section instead of failing. For example, if support for a package is dropped, resulting in its deletion from the package set, the anchor leading to its documentation should redirect to the release notes section where this case is explained.
> +
> +The checks are done directly by `nixos-render-docs`, by comparing with a collection of identifiers in `redirects.json` files. More information is provided in `nrd`'s [README](../pkgs/by-name/ni/nixos-render-docs/README.md).

````suggestion
The Nixpkgs manual is built with `nixos-render-docs`, which also runs consistency checks in order to prevent link rot.
More information is provided in [`nixos-render-docs`  contributor documentation](../pkgs/by-name/ni/nixos-render-docs/README.md).

If you remove a package, please redirect links to its documentation to the corresponding entry in release notes.
That way, bookmarks to that content will lead readers to an explanation for why things changed.

For example, assuming you removed some package Foo which had two sections in the Nixpkgs manual, make an entry in the release notes:

```
# release-notes.md
- []{#sec-nixpkgs-release-25.05-foo-removed} Foo was removed because it was abandoned upstream.
```

And make old links point to that release note entry:

```json
# redirects.json
  "foo-removed": [
    "release-notes.html#sec-nixpkgs-release-25.05-foo-removed",
    "index.html#ssec-packages-foo",
    "index.html#ssec-packages-foo-extensions",
  ],
```
````
