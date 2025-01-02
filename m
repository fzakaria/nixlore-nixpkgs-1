From: "myypo" <myypo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgx_ulid: init at 0.1.5
Date: Thu, 02 Jan 2025 22:25:36 +0000
Message-ID: <312398.c2568457063@nixpkgs.nixlore.dev>
In-Reply-To: <312398@nixpkgs.nixlore.dev>
References: <312398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312398#issuecomment-2568457063
X-GitHub-Login: myypo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minimal building example for the new version. Could not trick pgrx tests into using the already built extension with the running postgres instance.

```nix
{
  buildPgrxExtension,
  fetchFromGitHub,
  postgresql,
}:
buildPgrxExtension rec {
  inherit postgresql;

  pname = "pgx_ulid";
  version = "0.2.0";

  src = fetchFromGitHub {
    owner = "pksunkara";
    repo = "pgx_ulid";
    tag = "v${version}";
    hash = "sha256-VdLWwkUA0sVs5Z/Lyf5oTRhcHVzPmhgnYQhIM8MWJ0c=";
  };

  cargoHash = "sha256-Gn+SjzGaxnGKJYI9+WyE1+TzlF/2Ne43aKbXrSzfQKM=";

  # Upstream renames the extension when packaging
  # https://github.com/pksunkara/pgx_ulid/blob/084778c3e2af08d16ec5ec3ef4e8f345ba0daa33/.github/workflows/release.yml#L81
  postInstall =
    let
      installDir = "$out/share/postgresql/extension";
    in
    ''
      mv ${installDir}/${pname}.control ${installDir}/ulid.control
      mv ${installDir}/${pname}--${version}.sql ${installDir}/ulid--${version}.sql
    '';

  # pgrx tests try to install the extension into nix store
  doCheck = false;
}
```
