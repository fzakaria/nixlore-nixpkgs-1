From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snx-rs: 3.1.2 -> 4.4.1
Date: Wed, 04 Jun 2025 18:45:32 +0000
Message-ID: <413854.rc2127224417@nixpkgs.nixlore.dev>
In-Reply-To: <413854.patch.d5b61902ea2e@nixpkgs.nixlore.dev>
References: <413854@nixpkgs.nixlore.dev> <413854.patch.d5b61902ea2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413854#discussion_r2127224417
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snx-rs/package.nix b/pkgs/by-name/sn/snx-rs/package.nix
> @@ -45,19 +46,15 @@ rustPlatform.buildRustPackage rec {
> [...]
>    checkFlags = [
> -    "--skip=platform::linux::net::tests::test_default_ip"
> +    "--skip=platform::linux::net::tests::test_default_ip --skip=platform::linux::tests::test_xfrm_check"
>    ];
>  
>    useFetchCargoVendor = true;
> -  cargoHash = "sha256-E5OJVf9CkLn5mFtk4Yacs2OIvAuIw0idSs7QuTNvfgU=";
> +  cargoHash = "sha256-NcoTdu/CQRu0RuZjlngP8lTPaomEiPTcfn2hAt+YjwA=";

polish (non-blocking): Adding `versionCheckHook` can prevent issues like hash and version mismatches such as https://github.com/NixOS/nixpkgs/pull/413854#pullrequestreview-2896643940.

See https://github.com/NixOS/nixpkgs/blob/968c06a67be7aaea803dd1f47944597fd394e065/doc/hooks/versionCheckHook.section.md for details.

For example

```nix
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  doInstallCheck = true;
  versionCheckProgram = "${placeholder "out"}/bin/snx-rs";
  versionCheckProgramArg = "--version";
```
