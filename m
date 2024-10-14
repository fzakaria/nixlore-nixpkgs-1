From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seq-cli: init at 2024.3.922
Date: Mon, 14 Oct 2024 18:24:56 +0000
Message-ID: <348595.rc1799927650@nixpkgs.nixlore.dev>
In-Reply-To: <348595.patch.daf88706ecaf@nixpkgs.nixlore.dev>
References: <348595@nixpkgs.nixlore.dev> <348595.patch.daf88706ecaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348595#discussion_r1799927650
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seq-cli/package.nix b/pkgs/by-name/se/seq-cli/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  buildDotnetModule,
> +  fetchFromGitHub,
> +  dotnetCorePackages,
> +  testers,
> +  seq-cli,

Instead of adding the package to its own deps, use the function format of `buildDotnetModule`.

e.g.:
```nix
{
  buildDotnetModule,
  ...
}:
buildDotnetModule (finalAttrs: {
  pname = "seq-cli";
  version = "2024.3.922";

  src = fetchFromGitHub {
    owner = "datalust";
    repo = "seqcli";
    rev = "v${finalAttrs.version}";
    hash = "sha256-qqvuxG/QkkYjYw+p5QxLBWYHyltKDWT3JT167bEAdEI=";
  };

  ...
  executables = [ "seqcli" ];

  passthru.tests.version = testers.testVersion {
    package = finalAttrs.finalPackage;
    command = "seqcli version";
  };

  meta = {
    ...
  }
})
