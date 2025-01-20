From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/waagent: init module
Date: Mon, 20 Jan 2025 13:54:56 +0000
Message-ID: <362101.c2602489687@nixpkgs.nixlore.dev>
In-Reply-To: <362101@nixpkgs.nixlore.dev>
References: <362101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362101#issuecomment-2602489687
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey there! We found that after this change, OpenSSL errors prevented new machines from completing their provisioning. The openssl binary was expected to be at `/usr/bin/openssl`.
> 
> The fix for us was to set:
> 
> ```
> services.waagent.settings.OS.OpensslPath = "${pkgs.openssl}/bin/openssl";
> ```
> 
> Not sure where the fix should go: perhaps a rewrite of `/usr/bin/openssl` paths, or this setting always applied to the config unless it's changed away from a default?

This is intended to be fixed with #359365, where a default value of `ervices.waagent.settings.OS.OpensslPath` would be added.
