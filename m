From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gg-jj: fetchCargoTarball -> fetchCargoVendor
Date: Thu, 30 Jan 2025 13:57:04 +0000
Message-ID: <377033.c2624588627@nixpkgs.nixlore.dev>
In-Reply-To: <377033@nixpkgs.nixlore.dev>
References: <377033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377033#issuecomment-2624588627
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right — it turned out that the previous patch was impure, because native-tls and its dependencies weren't locked, and so Cargo would fetch the latest possible versions from the network.  This meant that the gg-jj.cargoDeps FOD was broken
since the first time native-tls or one of its dependencies released a new version.  To do this reproducibly we need to include all the added dependencies in the lockfile.  Doing that with a patch, we can now switch to fetchCargoVendor successfully.
