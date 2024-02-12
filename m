From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Mon, 12 Feb 2024 17:48:26 +0000
Message-ID: <284507.c1939233479@nixpkgs.nixlore.dev>
In-Reply-To: <284507@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#issuecomment-1939233479
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge I am removing `mkRenamedOptionModule` from Docker to avoid warnings. I would like to avoid introducing extra attributes in the migration process. I would go like this:

- singularity and podman both have `mkRenamedOptionModule` from `programs.singularity.enableNvidia` and `virtualisation.podman.enableNvidia` to `virtualisation.containers.cdi.dynamic.nvidia.enable` respectively.
- docker keeps `virtualisation.docker.enableNvidia` as a regular option for now, it sets:
  - The `nvidia` runtime wrapper if Docker < 25 (current behavior)
  - `virtualisation.containers.cdi.dynamic.nvidia.enable` if Docker >= 25

When we get rid of Docker < 25 from the tree, we can:

1. Remove Docker conditionals for CDI support
2. Add `mkRenamedOptionModule` for Docker along with the other two at `containers.nix`
3. Deprecate and remove enableNvidia from all runtimes
