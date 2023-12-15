From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hareThirdParty.hare-ev: init at unstable-2023-10-31
Date: Fri, 15 Dec 2023 18:44:09 +0000
Message-ID: <274505.c1858335429@nixpkgs.nixlore.dev>
In-Reply-To: <274505@nixpkgs.nixlore.dev>
References: <274505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274505#issuecomment-1858335429
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reviewed points

- [X] package path fits guidelines
- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package builds on x86_64-linux
- [ ] executables tested on x86_64-linux
	- N/A: There are no executables
- [X] `meta.description` is set and fits guidelines
- [X] `meta.license` fits upstream license
- [X] `meta.platforms` is set
- [X] `meta.maintainers` is set
- [X] build time only dependencies are declared in `nativeBuildInputs`
- [X] source is fetched using the appropriate function
- [X] the list of `phases` is not overridden
- [ ] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
	- N/A: No phase is overwritten
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
	- N/A: No patch is applied
- [ ] patches that are remotely available are fetched rather than vendored
	- N/A: No patch is applied

# Possible improvements

1. The date on `version` seems to be wrong:
    ```console
    [user@hostname:~/hare-ev]$ git log --format=reference 9bdbd02401334b7d762131a46e64ca2cd24846dc | head -n1
    9bdbd02 (loop::dispatch: fix write while read, 2023-10-05) # <- The date
    ```
1. `hare` may be used to get the `meta` attributes `platforms` and `badPlatforms`, removing the need of having `harec` as a pattern. This should be preferred, since, usually, `Hare` libraries have tests that already depend on `hare`.
