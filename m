From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] databricks-cli: init at 0.209.1
Date: Sat, 25 Nov 2023 23:04:07 +0000
Message-ID: <269630.rc1405255704@nixpkgs.nixlore.dev>
In-Reply-To: <269630.rc1405179113@nixpkgs.nixlore.dev>
References: <269630@nixpkgs.nixlore.dev> <269630.rc1405179113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269630#discussion_r1405255704
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +, unzip
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "databricks-cli";
> +  version = "0.209.1";
> +
> +  src = {

> ... or practices in nixpkgs that favor building from source

Yes, within nixpkgs we always prefer to build from sources if it's possible.

> I'm open to the idea of changing the package if it makes sense. Your advice would be helpful here! Especially since I'm still getting the hang of contributing.

Here you are:
```nix
{ lib
, stdenv
, fetchFromGitHub
, buildGoModule
, testers
, databricks-cli
}:

buildGoModule rec {
  pname = "databricks-cli";
  version = "0.209.1";

  src = fetchFromGitHub {
    owner = "databricks";
    repo = "cli";
    rev = "v${version}";
    hash = "sha256-6qsVMb5YVERqlJ2dLqTqmqzO6x5mjqe1dCm6eX9tt5U=";
  };

  vendorHash = "sha256-Urnwlj/J08AMz4M09wVqXvL3wzr3646IZDvu9XuT+yY=";

  postPatch = ''
    rm -fr bundle/internal/tf/codegen
  '';

  ldflags = [
    "-s"
    "-w"
    "-X github.com/databricks/cli/internal/build.buildVersion=${version}"
  ];

  postInstall = ''
    mv $out/bin/{cli,databricks-cli}
  '';

  doCheck = false;

  passthru.tests.version = testers.testVersion {
    package = databricks-cli;
    version = "v${version}";
  };

  meta = with lib; {
    description = "A command-line interface for Databricks";
    homepage = "https://github.com/databricks/cli";
    license = licenses.asl20;
    platforms = platforms.unix;
    maintainers = with maintainers; [ jl178 ];
    mainProgram = "databricks-cli";
  };
}
```
