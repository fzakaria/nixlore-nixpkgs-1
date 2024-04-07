From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcl: init at 0.8.5
Date: Sun, 07 Apr 2024 22:16:19 +0000
Message-ID: <302285.c2041626122@nixpkgs.nixlore.dev>
In-Reply-To: <302285@nixpkgs.nixlore.dev>
References: <302285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302285#issuecomment-2041626122
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the source is available on github, why not build from source directly?

nix-init almost generates a working package by default
Generated package
```nix
{ lib
, buildGoModule
, fetchFromGitHub
}:

buildGoModule rec {
  pname = "kcl";
  version = "0.8.5";

  src = fetchFromGitHub {
    owner = "kcl-lang";
    repo = "cli";
    rev = "v${version}";
    hash = "sha256-ZjEMgQukhBGY3LWqsGmLj3lKfLtNNaQugQs0cSLMb80=";
  };

  vendorHash = "sha256-jmqKMB85HxAlwH7FVjHrLCZQYuAJrguRfzIz1yMypjw=";

  ldflags = [
    "-X=kcl-lang.io/cli/pkg/version.version=${version}"
  ];

  subPackages = [ "cmd/kcl" ];

  meta = with lib; {
    description = "The KCL Command Line Interface (CLI";
    homepage = "https://github.com/kcl-lang/cli";
    license = licenses.asl20;
    maintainers = with maintainers; [ ];
    mainProgram = "cli";
  };
}
```
