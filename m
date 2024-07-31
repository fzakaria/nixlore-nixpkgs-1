From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: devzat
Date: Wed, 31 Jul 2024 14:48:02 +0000
Message-ID: <328815.c2260701164@nixpkgs.nixlore.dev>
In-Reply-To: <328815@nixpkgs.nixlore.dev>
References: <328815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328815#issuecomment-2260701164
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient I just ignored the sub packages that were causing the derivation's build to fail. and somehow when following the documentation and running the server, I managed to connect to it (also `netstat` showed the port allocation and usage properly).feel free to cantact upstream to see how ignoring these subModules would affect the overall functioning of the application. here is the derivation so far:
```
{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:

buildGoModule {
  pname = "devzat";
  version = "unstable-2024-07-26";

  src = fetchFromGitHub {
    owner = "quackduck";
    repo = "devzat";
    rev = "c98c58e03fd3703f5d500424e886e5f06fe0768d";
    hash = "sha256-AJpZY4KbNBTv4JxLyRm67gkw9Hbm76yfyWd55ablA3E=";
  };

  vendorHash = "sha256-SIG6eC6qwf5mFP99t4QzljhGYbnPfspcg7V3Bvk6p3A=";

  ldflags = [
    "-s"
    "-w"
  ];
  excludedPackages = [
    "./devzatapi"
    "./plugin"
  ];

  meta = {
    description = "The devs are over here at devzat, chat over SSH";
    homepage = "https://github.com/quackduck/devzat";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "devzat";
  };
}
```
