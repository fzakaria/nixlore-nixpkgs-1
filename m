From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] m1-terraform-provider-helper: init at 0.9.0
Date: Wed, 01 Jan 2025 12:19:17 +0000
Message-ID: <364608.c2566985362@nixpkgs.nixlore.dev>
In-Reply-To: <364608@nixpkgs.nixlore.dev>
References: <364608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364608#issuecomment-2566985362
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the checkPhase an additional package is downloaded, making the build fail if the sandbox is enabled.
```
Running phase: checkPhase
make[1]: Entering directory '/private/tmp/nix-build-m1-terraform-provider-helper-0.9.0.drv-0/source'
curl -L https://github.com/gotestyourself/gotestsum/releases/download/v1.8.1/gotestsum_1.8.1_darwin_arm64.tar.gz | tar -zOxf - gotestsum > ./bin/gotestsum-1.8.1 && chmod +x ./bin/gotestsum-1.8.1
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: github.com

gzip: stdin: unexpected end of file
tar: Child returned status 1
tar: Error is not recoverable: exiting now
make[1]: *** [Makefile:86: bin/gotestsum-1.8.1] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-m1-terraform-provider-helper-0.9.0.drv-0/source'
make: *** [Makefile:101: test-functional] Error 2
```
