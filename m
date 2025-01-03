From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: build webapp from source
Date: Fri, 03 Jan 2025 21:48:48 +0000
Message-ID: <370450.rc1902193135@nixpkgs.nixlore.dev>
In-Reply-To: <370450.rc1902115539@nixpkgs.nixlore.dev>
References: <370450@nixpkgs.nixlore.dev> <370450.rc1902115539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370450#discussion_r1902193135
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
> @@ -32,14 +34,54 @@ buildGoModule rec {
> [...]
> +  webapp = buildNpmPackage rec {
> +    pname = "mattermost-webapp";
> +    inherit version src;
> +
> +    sourceRoot = "${src.name}/webapp";
> +
> +    # Fix build dependency conflicts
> +    patchedPackageJSON = runCommand "package.json" { } ''

Tried this:

```nix
  src = fetchFromGitHub {
    owner = "mattermost";
    repo = "mattermost";
    rev = "v${version}";
    hash = "sha256-8Lacz1gxzpqtP2J3nJFLUqecB6Zm5TtBwQUEbISI3uQ=";
    postFetch = ''
     ${lib.getExe npm-lockfile-fix} $out/webapp/package-lock.json
    '';
  };
```

And got:

```
mattermost-webapp> Validating consistency between /build/source/webapp/package-lock.json and /nix/store/lr32hksv4qyybbdb23n5j93nv9q8gxwx-mattermost-webapp-9.11.6-npm-deps/package-lock.json
mattermost-webapp> Fixing lockfile
mattermost-webapp> Making cache writable
mattermost-webapp> Installing dependencies
mattermost-webapp> npm warn deprecated domexception@2.0.1: Use your platform's native DOMException instead
mattermost-webapp> npm error code ENOTCACHED
mattermost-webapp> npm error request to https://registry.npmjs.org/@hot-loader%2freact-dom failed: cache mode is 'only-if-cached' but no cached response is available.
mattermost-webapp> npm error A complete log of this run can be found in: /build/cache/_logs/2025-01-03T21_46_31_835Z-debug-0.log
mattermost-webapp> ERROR: npm failed to install dependencies
mattermost-webapp> Here are a few things you can try, depending on the error:
mattermost-webapp> 1. Set `makeCacheWritable = true`
mattermost-webapp>   Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
mattermost-webapp> 2. Set `npmFlags = [ "--legacy-peer-deps" ]`
```

Even with `--legacy-peer-deps` I get an ENOTCACHED so it's definitely possible that something is just missing in their package-lock.json. Still I wonder if we can fix this in postFetch rather than maintaining a package-lock.json in nixpkgs.
