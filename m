From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] semaphoreui: init at v2.19.17
Date: Mon, 01 Sep 2025 18:05:27 +0000
Message-ID: <422896.c3243035239@nixpkgs.nixlore.dev>
In-Reply-To: <422896@nixpkgs.nixlore.dev>
References: <422896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422896#issuecomment-3243035239
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @tellmeY18 ,

Is there a reason why you just download the binary package from GH and put it inside a derivation ? You could just compile the code directly to make it more Nix-friendly. Just put this quick code at work so that it compiles the frontend and then builds the go package for semaphore. Tested it, it works fine, and I could run the demo packages (by adding powershell, ansible, etc. in the environment, of course).
```nix
{
  lib,
  buildGoModule,
  fetchFromGitHub,
  buildNpmPackage,
  installShellFiles,
  callPackage,
}:

let
  pname = "semaphore-ui";
  version = "2.16.18";
  src = fetchFromGitHub {
    owner = "semaphoreui";
    repo = "semaphore";
    rev = "v${version}";
    hash = "sha256-leVWPaTS36nLaAQ7bk3tLiQbR907RxlwqTFd1ppuCDg=";
  };

  frontend = buildNpmPackage {
    inherit version;
    pname = "${pname}-frontend";
    src = "${src}/web";

    npmDepsHash = "sha256-GHw0xRMy/CCY63Ir1b858bTpbEddv3fDtch0Z8N4R+E=";

    installPhase = ''
      runHook preInstall
      mkdir -p $out
      cp -r ../api/public/* $out
      runHook postInstall
    '';

    npmPackFlags = [ "--ignore-scripts" ];
  };

  semaphore-ui = buildGoModule rec {
    inherit pname version src;

    vendorHash = "sha256-VChrZ492FO7Tll9/q2Cgb6ht9fOyYWSlv3C12d3EsrQ=";

    buildFlags = [
      "-tags"
      "netgo"
    ];

    subPackages = [
      "cli"
    ];

    ldflags = [
      "-s"
      "-w"
      "-X=github.com/semaphoreui/semaphore/util.Ver=${version}"
      "-X=github.com/semaphoreui/semaphore/util.Commit=${src.rev}"
      "-X=github.com/semaphoreui/semaphore/util.Date=0"
    ];

    nativeBuildInputs = [
      installShellFiles
    ];

    env = {
      CGO_ENABLED = 0;
    };

    preBuild = ''
      mkdir -p api/public
      cp -r ${frontend}/* api/public
    '';

    preInstall = ''
      mv "$GOPATH/bin/cli" "$GOPATH/bin/semaphore"
    '';

    postInstall = ''
      installShellCompletion --cmd semaphore \
        --bash <($out/bin/semaphore completion bash) \
        --fish <($out/bin/semaphore completion fish) \
        --zsh <($out/bin/semaphore completion zsh)
    '';

    meta = {
      description = "Modern UI and powerful API for Ansible, Terraform/OpenTofu/Terragrunt, PowerShell and other DevOps tools";
      homepage = "https://github.com/semaphoreui/semaphore";
      license = lib.licenses.mit;
      maintainers = with lib.maintainers; [ ];
      mainProgram = "semaphore-ui";
    };
  };

in
semaphore-ui
```
