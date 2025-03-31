From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rspamd: 3.11.0 -> 3.11.1
Date: Mon, 31 Mar 2025 15:59:19 +0000
Message-ID: <391135.rc2021317461@nixpkgs.nixlore.dev>
In-Reply-To: <391135.rc2009538064@nixpkgs.nixlore.dev>
References: <391135@nixpkgs.nixlore.dev> <391135.rc2009538064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391135#discussion_r2021317461
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rspamd.nix b/nixos/tests/rspamd.nix
> @@ -320,7 +320,6 @@ in
>  
>        machine.wait_until_fails('[ "$(postqueue -p)" != "Mail queue is empty" ]')
>        machine.fail("journalctl -u postfix | grep -i error >&2")
> -      machine.fail("journalctl -u postfix | grep -i warning >&2")

The warnings are due to the permissions of the config files. I haven't seen a problem with rspamd yet that only triggers a warning, so I think it should be fine to ignore warnings for now.
