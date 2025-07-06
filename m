From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/postgresql: fails to run in nixos-unstable (25.11.20250704.5c724ed)
Date: Sun, 06 Jul 2025 13:47:35 +0000
Message-ID: <422835.c3041643644@nixpkgs.nixlore.dev>
In-Reply-To: <422835@nixpkgs.nixlore.dev>
References: <422835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422835#issuecomment-3041643644
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great thanks! The problem is `btcpayserver` and `nbxplorer`

Here is the read out for 
`/nix/store/dc2a4d20imwb80dmnmxch42baphr18ww-unit-script-postgresql-post-start/bin/postgresql-post-start`

```
#!/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash
set -e

$PSQL -tAc '
  ALTER DATABASE "btcpaydb" OWNER TO "btcpayserver";
  ALTER DATABASE "nbxplorer" OWNER TO "nbxplorer";
'
```
