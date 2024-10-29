From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.insightface: disable tests on aarch64
Date: Tue, 29 Oct 2024 09:37:18 +0000
Message-ID: <351917.rc1820441972@nixpkgs.nixlore.dev>
In-Reply-To: <351917.patch.f3048326c03b@nixpkgs.nixlore.dev>
References: <351917@nixpkgs.nixlore.dev> <351917.patch.f3048326c03b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351917#discussion_r1820441972
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/insightface/default.nix b/pkgs/development/python-modules/insightface/default.nix
> @@ -58,19 +58,24 @@ buildPythonPackage rec {
> [...]
> -    command = "insightface-cli --help";
> -    # Doesn't support --version but we still want to make sure the cli is executable
> -    # and returns the help output
> -    version = "help";
> -  };
> +  passthru.tests.version =
> +    if (stdenv.buildPlatform.system != "aarch64-linux") then
> +      testers.testVersion {

```suggestion
  passthru.tests = lib.optionalAttrs stdenv.buildPlatform.system != "aarch64-linux" {
  version = testers.testVersion {
```

Otherwise, please use `versionCheckHook` and set `dontVersionCheck`.
