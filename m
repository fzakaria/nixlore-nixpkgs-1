From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: move paperless-manage to proper systemPackage
Date: Fri, 27 Dec 2024 11:54:54 +0000
Message-ID: <367496.c2563624008@nixpkgs.nixlore.dev>
In-Reply-To: <367496@nixpkgs.nixlore.dev>
References: <367496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367496#issuecomment-2563624008
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work on systems that use `doas` instead of `sudo`.
Ways to solve this:
- Add a simple runtime warning in `paperless-manage` that asks users to manually run the command with `doas`.
- Enable `sudo` in the paperless module. Unsafe and intrusive, not viable.
- Add `doas` support. I've implemented this [here](https://github.com/erikarvstedt/nixpkgs/commits/paperless-manage-doas/), feel free to squash.
   Because `doas` doesn't support `sudo` option `--preserve-env`, we sudo/doas-exec the whole `paperless-manage` script to run the env setup after sudo/doas.

   Note: Module `btrbk` has a [similar sudo/doas check](https://github.com/nixos/nixpkgs/blob/master/nixos/modules/services/backup/btrbk.nix#L97). It probably doesn't make sense yet to extract this to a common lib function.
