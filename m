From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use passthru instead of // to expose rev and friends; fetchgit: support adding extra passthru values
Date: Fri, 03 Jan 2025 01:29:47 +0000
Message-ID: <370432.rc1901408484@nixpkgs.nixlore.dev>
In-Reply-To: <370432.patch.75c308b93351@nixpkgs.nixlore.dev>
References: <370432@nixpkgs.nixlore.dev> <370432.patch.75c308b93351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370432#discussion_r1901408484
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -121,6 +122,6 @@ stdenvNoCC.mkDerivation {
>    passthru = {
>      gitRepoUrl = url;
>      inherit tag;
> -  };
> +  } // passthru;

I really like how this allows the caller to provide values for `passthru`. I don't like how the caller can override `gitRepoUrl` and `tag`, since I can't really come up with good usecases for those that aren't just the user shooting themselves in the foot. What do you think?

The other way would let the user provide whatever, but would assure users that `gitRepoUrl` and `tag` would be canonical from this function... so this:

```
passthru = passthru // {
  gitRepoUrl = url;
  inherit tag;
};
```

I could also see `rev` (aka `revWithTag`) being on this list for similar reasons.
