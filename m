From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpm.fetchDeps: doesn't work for cross compiling
Date: Tue, 01 Apr 2025 20:48:00 +0000
Message-ID: <394625.c2770648850@nixpkgs.nixlore.dev>
In-Reply-To: <394625@nixpkgs.nixlore.dev>
References: <394625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394625#issuecomment-2770648850
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I could reproduce the issue. However it not only affects `pnpm.fetchDeps`, but everything that tries to use the pnpm cli, for example running `pnpm --version` will give this error as well.

```nix
{
  stdenvNoCC,
  nodejs,
  pnpm_9,
}:

stdenvNoCC.mkDerivation {
  pname = "pnpm-test";
  version = "unstable";

  unpackPhase = ''
    node -e "console.log('hi')" # outputs hi
    ${nodejs}/bin/node -e "console.log('hi')" # cannot execute binary file: Exec format error

    node ${pnpm_9}/bin/pnpm --version # works, outputs 9.15.9
    ${pnpm_9}/bin/pnpm --version # original error: syntax error near unexpected token `('; `const [major, minor] = process.version.slice(1).split('.')'
  '';

  nativeBuildInputs = [
    nodejs
    pnpm_9
  ];
}
```

From the above code, in the first example when calling `pnpm` with the `node` binary works, because it uses the x86_64-linux `node`. However in the second example when directly running `pnpm` fails, because in the shebang there's a node binary for aarch64-linux (`#!/nix/store/n5yw01853m465vilf4vscs4l9picq2nm-nodejs-aarch64-unknown-linux-gnu-22.14.0/bin/node`).

I assume we need to tell `patchShebangs` to use the `buildPlatform`/`targetPlatform` rather than the `hostPlatform` when setting the `node` interpreter for the `pnpm` binary? I'd appreciate some guidence here, but I'll try to learn more about cross compilation soon.
