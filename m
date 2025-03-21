From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Fri, 21 Mar 2025 23:26:20 +0000
Message-ID: <388463.c2744669394@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-2744669394
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @2xsaiko what's your opinion on using options like `sslServerCert`, `enablePAM`, `enableQuota`, etc. to set parts of the config file now that there's a `settings` option? Do you think we should carry some of them over for setup convenience or just have users configure everything themselves via `settings`?

There's a bunch of config values that depend on these, they are not just options that set a single config value, I'd keep them. Especially enablePAM, since it also enables the PAM module.

mailLocation would be a candidate that could be removed imo, since the only thing it does is mail_location in the config. If you do, make sure to keep the default though.
