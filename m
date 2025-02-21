From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipenv: 2024.2.0 -> 2024.4.0
Date: Fri, 21 Feb 2025 10:52:05 +0000
Message-ID: <383880.r2632686725@nixpkgs.nixlore.dev>
In-Reply-To: <383880@nixpkgs.nixlore.dev>
References: <383880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383880#pullrequestreview-2632686725
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
build-system = [
  setuptools
];

nativeBuildInputs = [
  installShellFiles
];
```

Remove
```nix
  preCheck = ''
    export HOME="$TMPDIR"
  '';
```
and add `writableTmpDirAsHomeHook` to `nativeCheckInputs`.

Remove `with lib;` from `meta`.

Add `mainProgram = "pipenv";` in `meta`.

```nix
nativeCheckInputs = [
  ...
  versionCheckHook
];
versionCheckProgramArg = [ "--version" ];
```
