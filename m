From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectral-language-server: init at 1.0.8
Date: Wed, 24 Apr 2024 04:34:27 +0000
Message-ID: <301730.rc1577239578@nixpkgs.nixlore.dev>
In-Reply-To: <301730.rc1555644301@nixpkgs.nixlore.dev>
References: <301730@nixpkgs.nixlore.dev> <301730.rc1555644301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301730#discussion_r1577239578
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spectral-language-server/package.nix b/pkgs/by-name/sp/spectral-language-server/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    rev = "c9a7752b08e6bba937ef4f5435902afd41b6957f";
> +    hash = "sha256-VD2aAzlCnJ6mxPUSbNRfMOlslM8kLPqrAI2ah6sX9cU=";
> +  };
> +
> +  npmDepsHash = "sha256-/SvVDX3CSPKs6FVANVzXcrxhXrpBA2WE2bGdg5yYjK0=";
> +
> +  postPatch = ''
> +    cp ${./package-lock.json} ./package-lock.json

`npm install` doesn't work and throws errors with this lockfile because it doesn't contain integrity and resolve fields. I tried to add missing properties with jq, but there aren't fields of almost packages, so I feel so hard to add manually.


```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/iahfrils76ivsw6wq6pf191fh2halx7a-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
Executing npmConfigHook
Configuring npm
Validating consistency between /private/tmp/nix-build-spectral-language-server-1.0.8-unstable-2023-06-06.drv-0/source/package-lock.json and /nix/store/6zjmv3zjqlwrb2rwv7gsb6s>
Installing dependencies
npm WARN deprecated sourcemap-codec@1.4.8: Please use @jridgewell/sourcemap-codec instead
npm ERR! code ENOTCACHED
npm ERR! request to https://registry.npmjs.org/yocto-queue failed: cache mode is 'only-if-cached' but no cached response is available.

npm ERR! Log files were not written due to an error writing to the directory: /nix/store/6zjmv3zjqlwrb2rwv7gsb6sxhx61js8f-spectral-language-server-1.0.8-unstable-2023-06-06-n>
npm ERR! You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ "--legacy-peer-deps" ]`
```
