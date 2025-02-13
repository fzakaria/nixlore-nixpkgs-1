From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-metadata-mock: init at 1.13.0
Date: Thu, 13 Feb 2025 22:25:33 +0000
Message-ID: <365690.rc1955297876@nixpkgs.nixlore.dev>
In-Reply-To: <365690.rc1887603455@nixpkgs.nixlore.dev>
References: <365690@nixpkgs.nixlore.dev> <365690.rc1887603455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365690#discussion_r1955297876
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amazon-ec2-metadata-mock/package.nix b/pkgs/by-name/am/amazon-ec2-metadata-mock/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  vendorHash = "sha256-jRJX4hvfRuhR5TlZe7LsXaOlUCwmQGem2QKlX3vuk8c=";
> +
> +  subPackages = [ "cmd/" ];
> +
> +  postBuild = ''
> +    mv "$GOPATH/bin/cmd" "$GOPATH/bin/$mainProgram"
> +  '';

v1.13.0 released: https://github.com/aws/amazon-ec2-metadata-mock/releases/tag/v1.13.0

`pkgs/by-name/am/amazon-ec2-metadata-mock/package.nix`

```nix
{
  lib,
  buildGoModule,
  fetchFromGitHub,
  nix-update-script,
  versionCheckHook,
}:

buildGoModule rec {
  pname = "amazon-ec2-metadata-mock";
  version = "1.13.0";

  src = fetchFromGitHub {
    owner = "aws";
    repo = "amazon-ec2-metadata-mock";
    tag = "v${version}";
    hash = "sha256-gqzROHfwhd3i1GWSp58dBKjS1EU7Xu0Fqbzv2PoLaF8=";
  };

  vendorHash = "sha256-Px4vhFW1mhXbBuPbxEpukmeLZewF7zooOXKxL8sEFLU=";

  subPackages = [ "cmd/ec2-metadata-mock" ];

  doInstallCheck = true;

  nativeInstallCheckInputs = [ versionCheckHook ];

  versionCheckProgram = "${builtins.placeholder "out"}/bin/ec2-metadata-mock";

  versionCheckProgramArg = "--version";

  passthru = {
    updateScript = nix-update-script { };
  };

  meta = {
    description = "Tool to simulate Amazon EC2 instance metadata";
    homepage = "https://github.com/aws/amazon-ec2-metadata-mock";
    license = lib.licenses.asl20;
    mainProgram = "ec2-metadata-mock";
    maintainers = with lib.maintainers; [ arianvp ];
  };
}
```

`x86_64-linux` build:

```shell
$ nix-build -A amazon-ec2-metadata-mock

this derivation will be built:
  /nix/store/31i5bqqi03wq3bvs3pc7486xzxgx7kxk-amazon-ec2-metadata-mock-1.13.0.drv
building '/nix/store/31i5bqqi03wq3bvs3pc7486xzxgx7kxk-amazon-ec2-metadata-mock-1.13.0.drv'...
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/lxaj5sr89fapqrvm8kgwgwpsvybm9q27-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage ./cmd/ec2-metadata-mock
Running phase: checkPhase
?       github.com/aws/amazon-ec2-metadata-mock/cmd/ec2-metadata-mock   [no test files]
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/4vqnbv7f24iyijxabjz879i7fd3lji0j-amazon-ec2-metadata-mock-1.13.0
shrinking /nix/store/4vqnbv7f24iyijxabjz879i7fd3lji0j-amazon-ec2-metadata-mock-1.13.0/bin/ec2-metadata-mock
checking for references to /build/ in /nix/store/4vqnbv7f24iyijxabjz879i7fd3lji0j-amazon-ec2-metadata-mock-1.13.0...
patching script interpreter paths in /nix/store/4vqnbv7f24iyijxabjz879i7fd3lji0j-amazon-ec2-metadata-mock-1.13.0
stripping (with command strip and flags -S -p) in  /nix/store/4vqnbv7f24iyijxabjz879i7fd3lji0j-amazon-ec2-metadata-mock-1.13.0/bin
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 1.13.0 in the output of the command /nix/store/4vqnbv7f24iyijxabjz879i7fd3lji0j-amazon-ec2-metadata-mock-1.13.0/bin/ec2-metadata-mock --version
2025/02/13 22:24:38 Warning: Failed to find home directory due to error: $HOME is not defined
v1.13.0
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
/nix/store/4vqnbv7f24iyijxabjz879i7fd3lji0j-amazon-ec2-metadata-mock-1.13.0
```
