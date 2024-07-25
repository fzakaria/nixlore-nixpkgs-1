From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: logdy (go)
Date: Thu, 25 Jul 2024 17:06:33 +0000
Message-ID: <329883.c2250998524@nixpkgs.nixlore.dev>
In-Reply-To: <329883@nixpkgs.nixlore.dev>
References: <329883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329883#issuecomment-2250998524
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a starter derivation:
```nix
{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:

buildGoModule rec {
  pname = "logdyhq";
  version = "0.13.0";

  src = fetchFromGitHub {
    owner = "logdyhq";
    repo = "logdy-core";
    rev = "v${version}";
    hash = "sha256-HlIl/4C1wheAxc0ReUN8xQrXJ0djoO7E0qhRwyFHEiE=";
  };

  vendorHash = "sha256-kFhcbBMymzlJ+2zw7l09LJfCdps26Id+VzOehqrLDWU=";

  meta = with lib; {
    homepage = "https://logdy.dev";
    description = "Web based real-time log viewer";
    license = licenses.asl20;
    maintainers = with maintainers; [ sigmanificient ];
  };
}
```
maybe someone will know how to fix the compilation issue:
```
--- FAIL: TestClientLoad (0.11s)
    client_test.go:363: 
                Error Trace:    /build/source/http/client_test.go:363
                Error:          Not equal: 
                                expected: 20
                                actual  : 25
                Test:           TestClientLoad
panic: runtime error: index out of range [0] with length 0 [recovered]
        panic: runtime error: index out of range [0] with length 0
```
