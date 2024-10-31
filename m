From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: teach to override devNodes per pool
Date: Thu, 31 Oct 2024 12:57:18 +0000
Message-ID: <352393.c2449782145@nixpkgs.nixlore.dev>
In-Reply-To: <352393@nixpkgs.nixlore.dev>
References: <352393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352393#issuecomment-2449782145
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a lot of different trade-offs in [selecting which `/dev/*` to use for a pool](https://openzfs.github.io/openzfs-docs/Project%20and%20Community/FAQ.html#selecting-dev-names-when-creating-a-pool-linux). In some cases, it might be wanted to have one pool imported with e.g. `-d /dev/disk/by-id`, and another with e.g. `-d /dev/disk/by-path`. One example might be a root pool vs. data pool with different wants w.r.t. disk replacement and physical topology.

My concrete example is two pools, where one uses LUKS encrypted devices (so needs `/dev/mapper`), but another pool is not and needs a different one. Before this change, it was impossible to express this as the `devNodes` option applied to all pools, meaning one of the pools would fail to import via the generated import service. This change makes it possible to set `boot.zfs.pools.mypool.devNodes` to override `boot.zfs.pools.devNodes`.
