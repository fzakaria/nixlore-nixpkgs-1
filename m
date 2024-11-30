From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/eval: add markdown of added, removed and changed
Date: Sat, 30 Nov 2024 14:01:13 +0000
Message-ID: <360339.c2508971788@nixpkgs.nixlore.dev>
In-Reply-To: <360339@nixpkgs.nixlore.dev>
References: <360339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360339#issuecomment-2508971788
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some experiments:
```
$ jq -r '.rebuildsByKernel | to_entries[] | "* \(.key) \(.value | length | tostring)", "  * \(.value[])"' < changed-paths.json
* darwin 4
  * hello
  * tests.checkpointBuildTools
  * tests.config.allowPkgsInPermittedInsecurePackages
  * tests.devShellTools.nixos
* linux 6
  * hello
  * tests.checkpointBuildTools
  * tests.config.allowPkgsInPermittedInsecurePackages
  * tests.devShellTools.nixos
  * tests.devShellTools.unstructuredDerivationInputEnv
  * tests.devShellTools.valueToString
```
* darwin 4
  * hello
  * tests.checkpointBuildTools
  * tests.config.allowPkgsInPermittedInsecurePackages
  * tests.devShellTools.nixos
* linux 6
  * hello
  * tests.checkpointBuildTools
  * tests.config.allowPkgsInPermittedInsecurePackages
  * tests.devShellTools.nixos
  * tests.devShellTools.unstructuredDerivationInputEnv
  * tests.devShellTools.valueToString
