From: "MichaelOultram-pexip" <MichaelOultram-pexip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_cargo-insta_1.33.0_=E2=86=92_1.39.0?=
Date: Mon, 01 Jul 2024 08:42:52 +0000
Message-ID: <317404.c2199575960@nixpkgs.nixlore.dev>
In-Reply-To: <317404@nixpkgs.nixlore.dev>
References: <317404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317404#issuecomment-2199575960
X-GitHub-Login: MichaelOultram-pexip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy I ended up using the version from crates.io as a temporary fix:
```
{
  lib,
  rustPlatform,
  fetchCrate,
}:
rustPlatform.buildRustPackage rec {
  pname = "cargo-insta";
  version = "1.39.0";

  src = fetchCrate {
    inherit pname version;
    hash = "sha256-LUgiTIVWjxPTCQ1gZq5zL2UMxnEfC09w9xudn/9AUwM=";
  };

  cargoHash = "sha256-FH1d8sub8oqUnEr7oO6vofdLoL6KIHgOuF3Exar75t0=";

  meta = with lib; {
    description = "A Cargo subcommand for snapshot testing";
    mainProgram = "cargo-insta";
    homepage = "https://github.com/mitsuhiko/insta";
    changelog = "https://github.com/mitsuhiko/insta/blob/${version}/CHANGELOG.md";
    license = licenses.asl20;
    maintainers = with maintainers; [figsoda oxalica matthiasbeyer];
  };
}
```
