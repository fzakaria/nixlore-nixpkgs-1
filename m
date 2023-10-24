From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/virtualisation/nixos-containers: add systemCallFilter option, remove null checks
Date: Tue, 24 Oct 2023 22:00:57 +0000
Message-ID: <263222.rc1370860102@nixpkgs.nixlore.dev>
In-Reply-To: <263222.rc1370827739@nixpkgs.nixlore.dev>
References: <263222@nixpkgs.nixlore.dev> <263222.rc1370827739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263222#discussion_r1370860102
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -173,6 +173,9 @@ let
>          ${optionalString (cfg.additionalCapabilities != null && cfg.additionalCapabilities != [])
>            ''--capability="${concatStringsSep "," cfg.additionalCapabilities}"''
>          } \
> +        ${optionalString (cfg.systemCallFilter != null && cfg.systemCallFilter != [])

Feel free to just not do it. I really don't believe there's any good reason to. Maybe even make another commit, fixing up the others if you'd like. We have quite a large test suite for these (see `nixos/tests/containers-*.nix`), so it probably shouldn't be a problem if all of them succeed.
