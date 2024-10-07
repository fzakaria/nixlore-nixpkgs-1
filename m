From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] antora-lunr-extension: init at 1.0.0-alpha.8
Date: Mon, 07 Oct 2024 18:09:38 +0000
Message-ID: <332341.rc1790668821@nixpkgs.nixlore.dev>
In-Reply-To: <332341.rc1790626276@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev> <332341.rc1790626276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341#discussion_r1790668821
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antora-ui-default/package.nix b/pkgs/by-name/an/antora-ui-default/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  # > -- [3]
> +  #
> +  # To avoid bloating the repository archive size, the UI bundle is not stored
> +  # in Nixpkgs.
> +  #
> +  # For reference, the UI bundle from [3] is 300K large.
> +  #
> +  # [3]: https://gitlab.com/trueNAHO/antora-ui-default/-/commit/83bf9bf5f22a6dee397f8b089eb0315c14a278b5

> This wants to be landed on top of the repo property

What exactly do you mean by "landed on top of the repo property"?

Do you mean that the comment should be placed as follows:

```nix
src = fetchFromGitLab {
  hash = null;
  owner = null;

  # > The UI bundle is fetched from lib.maintainers.naho's antora-ui-default
  # > fork for the following reasons:
  # >
  # > [...]
  repo = null;

  rev = null;
};
```

Would it not be better to place the comment like this:

```nix
# > The UI bundle is fetched from lib.maintainers.naho's antora-ui-default fork
# > for the following reasons:
# >
# > [...]
src = fetchFromGitLab {
  hash = null;
  owner = null;
  repo = null;
  rev = null;
};
```
