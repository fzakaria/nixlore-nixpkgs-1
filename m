From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: add publish and web tests
Date: Sat, 09 Mar 2024 06:08:05 +0000
Message-ID: <294070.r1926099090@nixpkgs.nixlore.dev>
In-Reply-To: <294070@nixpkgs.nixlore.dev>
References: <294070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294070#pullrequestreview-1926099090
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Okay, code seems to do the required basic tests and they all pass. Thank you very much for this!

using
```bash
for package in sdk_6_0 sdk_7_0 sdk_8_0 dotnet_8.sdk; do
    nix-build --attr "pkgs.dotnetCorePackages.$package.passthru.tests" 2>&1 | sed -e "s/^/$package: /";
done
```
these were the result logs: https://gist.github.com/GGG-KILLER/2d5541df5248ac5b6e19115ed9cdde79

Reviewed-by: GGG-KILLER <GGG-KILLER@users.noreply.github.com>
