From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: Deprecate and remove (buildPython* { ... }).override
Date: Fri, 25 Oct 2024 02:51:12 +0000
Message-ID: <333670.c2436703892@nixpkgs.nixlore.dev>
In-Reply-To: <333670@nixpkgs.nixlore.dev>
References: <333670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333670#issuecomment-2436703892
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change means these lines https://github.com/NixOS/nixpkgs/blob/7c3919bc73a2c2198e8c759285b90a7fcb909a76/pkgs/top-level/python-packages.nix#L15968-L15974
>
>
> ...always have been broken?

The `override` attribute from these lines are provided by `callPackage` instead of `buildPythonPackage`, and will remain available.

These are the `<pkg>.override` introduced in the Nixpkgs Reference Manual. The "override interface" also refers to the `callPackage`-provided `override` attribute.

As I mentioned in the PR description,

> This change does not affect the override interface of most Python packages, as the override interface is provided by callPackage and shadows the locally defined override attribute.
