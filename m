From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Mon, 05 Feb 2024 14:22:28 +0000
Message-ID: <286172.rc1478334219@nixpkgs.nixlore.dev>
In-Reply-To: <286172.rc1477819283@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev> <286172.rc1477819283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#discussion_r1478334219
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -195,15 +202,16 @@ in {
>      listenerType = workerContext: types.submodule {

This is still required to set the correct defaults. Without this we can't set defaults based on `config.path`.
You can use `nix-build -A nixosTests.matrix-synapse.nodes.serverpostgres.system.build.toplevel; grep -o '/nix/store/.*-homeserver\.yaml' result/etc/systemd/system/matrix-synapse.service | xargs cat` to see that the default listener for synapse still contains bind addresses, port *and* mode despite path being null.
