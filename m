From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tlsrouter: init
Date: Mon, 17 Mar 2025 11:58:46 +0000
Message-ID: <390619.c2729221160@nixpkgs.nixlore.dev>
In-Reply-To: <390619@nixpkgs.nixlore.dev>
References: <390619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390619#issuecomment-2729221160
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
  buildGoModule,
  fetchFromGitHub,
  lib,
  nix-update-script,
}:

buildGoModule {
  pname = "tlsrouter";
  version = "0-unstable-2025-02-22";

  src = fetchFromGitHub {
    owner = "inetaf";
    repo = "tcpproxy";
    rev = "c4b9df066048ad2ab5c32235362fa94444a24ebe";
    hash = "sha256-N/kdZ1esDnEaboDLU/WjXftA0a2PcOFnxDfojSYXyNQ=";
  };

  vendorHash = "sha256-AFgBQsufrJhfMnbSAOyfgSK6StMix0zKvsRJJx4jmtY=";

  subPackages = [ "cmd/tlsrouter" ];

  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };

  meta = {
    description = "TLS proxy that routes connections to backends based on the TLS SNI";
    homepage = "https://github.com/inetaf/tcpproxy";
    license = lib.licenses.asl20;
    mainProgram = "tlsrouter";
    maintainers = with lib.maintainers; [ xsteadfastx ];
    platforms = lib.platforms.unix;
  };
}
```
