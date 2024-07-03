From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch from `mkYarnPackage` to `yarn{Config,Build}Hook`.
Date: Wed, 03 Jul 2024 08:06:35 +0000
Message-ID: <324246.c2205364081@nixpkgs.nixlore.dev>
In-Reply-To: <324246@nixpkgs.nixlore.dev>
References: <324246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324246#issuecomment-2205364081
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for willing to cooperate @gador . Indeed this can become complex... The new hooks I added indeed usually makes things a bit simpler, but in such a complex case as you describe, you will have to play with it yourself, and there is no migration guide. However, there are many migration examples in #318015 .

The non-trivial update scripts were discussed a bit in https://github.com/NixOS/nixpkgs/pull/318015 . I believe that with the new hooks you should be able to reach a point where you don't vendor any file (neither `yarn.lock` or `package.json`), and you should also be able to update your package with `nix-update` which is capable of updating the hash of the `offlineCache` by itself.
