From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_Atlas_0.14.1=E2=86=92_0.15.0?=
Date: Mon, 13 Nov 2023 09:37:10 +0000
Message-ID: <267136.c1807780665@nixpkgs.nixlore.dev>
In-Reply-To: <267136@nixpkgs.nixlore.dev>
References: <267136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267136#issuecomment-1807780665
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made some progress on the updating the package with the new dependencies. Currently, I've encountered an issue where it can't find postgres.h. I'm sure it's something simple I'm missing, and I don't have the time right now. So, I thought I would share what I got so far. (:
```
{ lib, buildGoModule, fetchFromGitHub, installShellFiles, libpg_query, xxHash, postgresql }:

buildGoModule rec {
  pname = "atlas";
  version = "0.15.0";

  src = fetchFromGitHub {
    owner = "ariga";
    repo = "atlas";
    rev = "v${version}";
    hash = "sha256-qEui+Y7auNFJwLSUT90jJH7IPgNW06phbJel9y3C1bk=";
  };

  modRoot = "cmd/atlas";

  vendorHash = "sha256-6FABkSPXewOP8TmSoEyMcIDe2Coyf/aJBIqTI/hLoVw=";

  nativeBuildInputs = [ installShellFiles ];
  buildInputs = [ libpg_query xxHash postgresql ];

  env.GOWORK = "off";

  ldflags = [ "-s" "-w" "-X ariga.io/atlas/cmd/atlas/internal/cmdapi.version=v${version}" ];

  subPackages = [ "." ];

  postInstall = ''
    installShellCompletion --cmd atlas \
      --bash <($out/bin/atlas completion bash) \
      --fish <($out/bin/atlas completion fish) \
      --zsh <($out/bin/atlas completion zsh)
  '';

  meta = with lib; {
    description = "A modern tool for managing database schemas";
    homepage = "https://atlasgo.io/";
    changelog = "https://github.com/ariga/atlas/releases/tag/v${version}";
    license = licenses.asl20;
    maintainers = [ maintainers.marsam ];
    mainProgram = "atlas";
  };
}

```
