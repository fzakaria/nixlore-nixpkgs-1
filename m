From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.unstable: build from master, re-init at 2.22.0.pre20240321_6fd2f42c
Date: Tue, 23 Apr 2024 20:25:34 +0000
Message-ID: <305951.c2073382891@nixpkgs.nixlore.dev>
In-Reply-To: <305951@nixpkgs.nixlore.dev>
References: <305951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305951#issuecomment-2073382891
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps i would be possible to have a package `meta` field to indicate that the package is only available in unstable? I.e., something like `meta.unstableOnly`. If true and when using a non-unstable channel, it could work a bit like `broken = true`. So it could be left unchanged in the stable branches but attempts to build it would fail with an error message.

In any case, overall I think it is reasonable to have this type of package. Backwards incompatibilities and other similar breakage is very stressful when they are discovered after a release. It so happens to be that I've been working a little on creating some basic integration tests for Home Manager (`nix build --option sandbox false -L .#integration-test-all`). But it just uses whatever `pkgs.nix` is in Nixpkgs and these integration tests are currently only run manually.
