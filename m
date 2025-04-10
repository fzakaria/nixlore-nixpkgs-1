From: "jacob-swanson" <jacob-swanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DuckDB Extensions
Date: Thu, 10 Apr 2025 01:41:45 +0000
Message-ID: <370630.c2791340352@nixpkgs.nixlore.dev>
In-Reply-To: <370630@nixpkgs.nixlore.dev>
References: <370630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370630#issuecomment-2791340352
X-GitHub-Login: jacob-swanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to try getting the new duckdb ui extension to work. I wasn't able to figure out how to build the extension as a nix pkg. However, I was able to follow [Packaging/Binaries](https://nixos.wiki/wiki/Packaging/Binaries) to get their binary running instead. Maybe this would be a better route for those that want to use extensions?

```nix
duckdb-bin = pkgs.stdenv.mkDerivation rec {
  pname = "duckdb-bin";
  version = "1.2.1";
  src = pkgs.fetchzip {
    url = "https://github.com/duckdb/duckdb/releases/download/v${version}/duckdb_cli-linux-amd64.zip";
    hash = "sha256-lriOKgvTLgrJNjjS6gnY90fJ303jAVKnnWprAkNzLg8=";
  };
  nativeBuildInputs = with pkgs; [
    autoPatchelfHook
  ];
  buildInputs = with pkgs; [
    libcxx
    libgcc
    openssl
  ];
  sourceRoot = ".";
  installPhase = ''
    runHook preInstall
    install -m755 -D source/duckdb $out/bin/duckdb-bin
    runHook postInstall
  '';
};
```
After this, DuckDB expects SSL certs at `/etc/ssl/cert.pem`. I created a symlink for it, and was able to successfully launch the ui.
```console
$ sudo ln -sf /etc/ssl/certs/ca-bundle.crt /etc/ssl/cert.pem
$ duckdb-bin -ui
```
The ui extension may need to be loaded and started by running this after starting duckdb.
```sql
install ui;
load ui;
call start_ui();
```
