From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {mpich,openmpi}: optionally link against slurm's libpmi2
Date: Wed, 24 Jan 2024 20:09:26 +0000
Message-ID: <283071.rc1465483260@nixpkgs.nixlore.dev>
In-Reply-To: <283071.patch.0a06b6d7084b@nixpkgs.nixlore.dev>
References: <283071@nixpkgs.nixlore.dev> <283071.patch.0a06b6d7084b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283071#discussion_r1465483260
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix

I'm looking at https://github.com/pmodels/mpich/pull/6662 and trying to think what could be the `callPackage` interface that we could fix now and reuse once we update to `4.2.x`? The `--with-pmi{1,2}` options are claimed to expect paths, except I think in case of `pmix` their values are optional and just dropping stuff in `buildInputs` still "works". There's no explicit option to mirror for slurm's pmi support, because `--with-pmilib=slurm` was a temporary hack? And I don't think we want packages or strings with store paths as arguments because that might be bad for splicing

@markuskowa?
