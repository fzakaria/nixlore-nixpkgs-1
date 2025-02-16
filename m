From: "expenses" <expenses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2025.4 -> 2025.6.1
Date: Sun, 16 Feb 2025 16:03:59 +0000
Message-ID: <380203.c2661499539@nixpkgs.nixlore.dev>
In-Reply-To: <380203@nixpkgs.nixlore.dev>
References: <380203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380203#issuecomment-2661499539
X-GitHub-Login: expenses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
(shader-slang.override {
                spirv-headers = (spirv-headers.overrideAttrs {
                    src = fetchFromGitHub {
                        owner = "KhronosGroup";
                        repo = "SPIRV-Headers";
                        rev = "767e901c986e9755a17e7939b3046fc2911a4bbd";
                        hash = "sha256-mXj6HDIEEjvGLO3nJEIRxdJN28/xUA2W+r9SRnh71LU=";
                      };
                });
                
              }).overrideAttrs (arrs: {
                src = fetchFromGitHub {
                  owner = "shader-slang";

                  repo = "slang";
                  rev = "e043428c5ac263fdb61072bd769fef769e8b08e4";
                  fetchSubmodules = true;
                  hash = "sha256-qyUx0fwr6pLo9fAynBlo4m7JFcs3lnTcnebA6LGqTo0=";
                };
              })
```

This workaround has been working for me
