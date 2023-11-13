From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: deprecate ensurePermissions, fix ensureUsers for postgresql15
Date: Mon, 13 Nov 2023 19:07:43 +0000
Message-ID: <266270.c1808841978@nixpkgs.nixlore.dev>
In-Reply-To: <266270@nixpkgs.nixlore.dev>
References: <266270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266270#issuecomment-1808841978
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With all those commits:
```
❯ NIXPKGS_ALLOW_INSECURE=1 lln nom-build test-all-pg-depending-modules.nix
Finished at 20:07:10 after 1m15s
/nix/store/jbcvj653z7qv9g35ngc9hn9q0ka4z16p-vm-test-run-atuin
/nix/store/8wgiijxwzx2ybv875q7bji26xjfxhki3-vm-test-run-grafana-basic
/nix/store/rhxsq1p0l7bwb4q4z18pnr69vp6rg8g9-vm-test-run-freshrss
/nix/store/5n5i1ldmi12lrhmpq9haw8x1gkrybwg8-vm-test-run-gotosocial
/nix/store/h4xa247ijwawyj4q5pl1ghba2p42rysi-vm-test-run-hockeypuck
/nix/store/v1g179in9zyi13cyyzn7i1nxk35i5p5l-vm-test-run-home-assistant
/nix/store/qv4h2mk7hy95a3gw6hnn1rbz2wyv3kw9-vm-test-run-invidious
/nix/store/b64vcq3gpkxrzz8dmvy7xih6x2f56nxs-vm-test-run-lemmy
/nix/store/ws001qwnk7wl3a9fw3l1pr7qlybqf2x5-vm-test-run-listmonk
/nix/store/7fyzyscvfkapirp845dp4z7ljvllhxk3-vm-test-run-miniflux
/nix/store/9slhs9akn7mfpril3ya1p1zgj40aqfc8-vm-test-run-mobilizon
/nix/store/wzvzpwi9b2g7i16rhmwq4kj6c9qk658x-vm-test-run-moodle
/nix/store/21fgpdz4za56q5ghakfnpxfbr01dmgyn-vm-test-run-netbox-upgrade
/nix/store/s099licm1108z35hxcgyn5br348a7azr-vm-test-run-netbox
/nix/store/lby92jsxkjcqbibdmb2pijf99ajrcxhv-vm-test-run-netbox
/nix/store/hmilpjvx24q30hklib07qgsr72w4lz1d-vm-test-run-outline
/nix/store/m8wxljvx4ympiwywp6v809xhq34akcpy-vm-test-run-paperless
/nix/store/q88ihm17nlhkga4vg1m3xzywzis9pa0c-vm-test-run-peering-manager
/nix/store/vjjzsp00hxicrj7wzkyc498mkg5y8y8d-vm-test-run-pgadmin4
/nix/store/pfmfdixywcdmpsii636pk5fna2y2hqm1-vm-test-run-pgbouncer
/nix/store/jh0d12gxfpkqj1k34zsjc9blf3yhbjs6-vm-test-run-roundcube
/nix/store/yfch9makqi1h9rj2jhc175avjw0w0nbl-vm-test-run-sftpgo
/nix/store/c3g9kg5dkrgz2fn0nflb9khssnba54cw-vm-test-run-sourcehut
/nix/store/8fvkyi9yq7q749hw1bvd2d6idrksj10i-vm-test-run-sympa
/nix/store/w0x2vqqdvl6ric3h4110nn9lakxsn18j-vm-test-run-vikunja
/nix/store/azi5kzcwj8fnv9p1ab3h1dxpbq036qja-vm-test-run-wiki-js
/nix/store/c4f56hz12xz7z62vh8h4pssrxfvdbqbb-vm-test-run-zammad
```
with
```
{ pkgs ? import <nixpkgs> {} }:
with pkgs.nixosTests;
{
  inherit zammad listmonk roundcube sympa atuin forgejo gitea redmine hockeypuck gotosocial lemmy mastodon invidious pgbouncer
    mediawiki miniflux moodle netbox-upgrade netbox_3_5 netbox_3_6 nextcloud outline peering-manager pixelfed ferretdb
    freshrss-pgsql home-assistant paperless pgadmin4 powerdns-admin sftpgo vikunja wiki-js mobilizon sourcehut;
  # dex-oidc fails.
  # coder doesn't build.
  # odoo has insecure dependencies.
  inherit (grafana) basic;
}
```
as a test file.
