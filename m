From: "ipsavitsky" <ipsavitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: fix database leak when serving media
Date: Mon, 03 Mar 2025 10:16:05 +0000
Message-ID: <386167.c2693881140@nixpkgs.nixlore.dev>
In-Reply-To: <386167@nixpkgs.nixlore.dev>
References: <386167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386167#issuecomment-2693881140
X-GitHub-Login: ipsavitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @ipsavitsky, would you mind taking a look at these changes? Since you recently merged a PR wrt tandoor-recipes.

This LGTM overall. I don't have permissions to approve your PR. 

This is personal preference, But I don't like how MEDIA_ROOT is used in this module. It seats among other environment variables, yet has special behaviour only discoverable if one opens the source. I. personally, would much prefer everything in `extraConfig` remain as additional envvars and have a separate `dataDir` option that other services have.

WRT to the `builtins.warn`, I am relatively new to nixpkgs and don't know what the correct procedure is with this. cc @ambroisie
