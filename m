From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Fri, 24 Oct 2025 14:17:45 +0000
Message-ID: <408414.rc2460725109@nixpkgs.nixlore.dev>
In-Reply-To: <408414.patch.9bfc2e203bf0@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev> <408414.patch.9bfc2e203bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#discussion_r2460725109
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
> @@ -1,125 +1,81 @@
> [...]
> +  language: attrs:
> +  lib.nameValuePair "tree-sitter-${language}" (
> +    {
> +      # Default to the source attr name as the language
> +      inherit language;
> +
> +      # Insert auto-update support
> +      passthru = { inherit updateScript; };

It'd be good if we could override the `--version` arg of the updateScript with an `unstable` attribute or similar.
```nix
      passthru.updateScript = mkUpdateScript (
        lib.optionals attrs.unstable [
          "--version"
          "skip"
        ]
      );
```
where
```nix
  mkUpdateScript =
    args:
    nix-update-script {
      extraArgs = [
        "--override-filename"
        "pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix"
      ]
      ++ args;
    };
```
Because right now e.g. `tree-sitter-tera` fails with:
```
--- SHOWING ERROR LOG FOR tree-sitter-tera-0.1.0 ----------------------

Traceback (most recent call last):
  File "/nix/store/ld8v4m9dim4qi96sam5pzls8wapnq41a-nix-update-1.13.1/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/ld8v4m9dim4qi96sam5pzls8wapnq41a-nix-update-1.13.1/lib/python3.13/site-packages/nix_update/__init__.py", line 469, in main
    package = update(options)
  File "/nix/store/ld8v4m9dim4qi96sam5pzls8wapnq41a-nix-update-1.13.1/lib/python3.13/site-packages/nix_update/update.py", line 209, in update
    update_hash = update_version(
        opts,
    ...<3 lines>...
        opts.version_regex,
    )
  File "/nix/store/ld8v4m9dim4qi96sam5pzls8wapnq41a-nix-update-1.13.1/lib/python3.13/site-packages/nix_update/update.py", line 113, in update_version
    new_version = fetch_new_version(opts, package, version, preference, version_regex)
  File "/nix/store/ld8v4m9dim4qi96sam5pzls8wapnq41a-nix-update-1.13.1/lib/python3.13/site-packages/nix_update/update.py", line 103, in fetch_new_version
    return fetch_latest_version(package.parsed_url, config)
  File "/nix/store/ld8v4m9dim4qi96sam5pzls8wapnq41a-nix-update-1.13.1/lib/python3.13/site-packages/nix_update/version/__init__.py", line 206, in fetch_latest_version
    raise VersionError(msg)
nix_update.errors.VersionError: Please specify the version. We can only get the latest version from codeberg/crates.io/gitea/github/gitlab/pypi/savannah/sourcehut/rubygems/npm projects right now
```
I gave `lib.optionals (attrs.version == "0.0.0") [...]` a try as well, but that doesn't work for a good amount of grammars atm.
