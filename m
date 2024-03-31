From: "siph" <siph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_invidious_0.20.1-unstable-2024-03-08_?= =?utf-8?q?=E2=86=92_0.20.1-unstable-2024-03-31?=
Date: Sun, 31 Mar 2024 22:35:39 +0000
Message-ID: <300537.c2028934755@nixpkgs.nixlore.dev>
In-Reply-To: <300537@nixpkgs.nixlore.dev>
References: <300537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300537#issuecomment-2028934755
X-GitHub-Login: siph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an overlay with the fix until then:
```nix
(final: prev: {
    invidious = prev.invidious.overrideAttrs (_oldAttrs: {
      src = prev.fetchFromGitHub {
        owner = "iv-org";
        repo = "invidious";
        fetchSubmodules = true;
        rev = "08390acd0c17875fddb84cabba54197a5b5740e4";
        sha256 = "sha256-75C/ImX/PYikVdSO4rZM/aYyEgx6pU90BHNeRFfcsDM=";
      };
    });
})

```
