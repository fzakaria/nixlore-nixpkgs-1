From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: document commonly used fetchgit flags
Date: Thu, 14 Nov 2024 10:34:42 +0000
Message-ID: <355685.rc1841988290@nixpkgs.nixlore.dev>
In-Reply-To: <355685.patch.1712d71ea76c@nixpkgs.nixlore.dev>
References: <355685@nixpkgs.nixlore.dev> <355685.patch.1712d71ea76c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355685#discussion_r1841988290
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -755,25 +755,42 @@ Used with Subversion. Expects `url` to a Subversion directory, `rev`, and `hash`
> [...]
> +
> +- `fetchSubmodules`: Whether to also fetch the submodules of a repository.
> +- `fetchLFS`: Whether to fetch LFS objects.
> +- `postFetch`: Shell code executed after the file has been fetched successfully.
> +  This can do things like check or transform the file.
> +- `leaveDotGit`: Whether the `.git` directory of the clone should *not* be removed after checkout.
> +  Be warned though that the git repository format is not stable and this flag is therefore not suitable for actual use by itself.
> +  Only use this for testing purposes or in conjunction with removing the `.git` directory in `postFetch`.

```suggestion
- `leaveDotGit`: Whether the `.git` directory of the clone should *not* be removed after checkout.

  Be warned though that the git repository format is not stable and this flag is therefore not suitable for actual use by itself.
  Only use this for testing purposes or in conjunction with removing the `.git` directory in `postFetch`.
```

This will ovoid a big blob in the list item, which makes it slightly more readable.

I'd generally recommend [using definition lists for function arguments](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#function-arguments) though.
