From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "SSL certificate problem: unable to get local issuer certificate" on several packages
Date: Tue, 24 Jun 2025 08:38:05 +0000
Message-ID: <409848.c2999361873@nixpkgs.nixlore.dev>
In-Reply-To: <409848@nixpkgs.nixlore.dev>
References: <409848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409848#issuecomment-2999361873
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any updates? I encounter similar problems.
> 
> I manually test this cmd: `/nix/store/ymdd6n9m3lxybvhxx7d1axdrpp4njy1x-nix-prefetch-git https://github.com/stevearc/conform.nvim.git`
> 
> and get the log:
> 
> ```
> fatal: unable to access 'https://github.com/stevearc/conform.nvim.git/': SSL certificate problem: self-signed certificate in certificate chain
> ```
> 
> I try set & unset all possible SSL related env var, but nothing works. I could make a successful curl to github with server ca-certificates.
> 
> I'm executing this within a container with `sandbox false` option.

Thanks for reporting.


AFAICT "SSL certificate problem: self-signed certificate in certificate chain" means that the machine is probably behind a proxy or something, but the local certificate bundle, which would make it trust the proxy, is not being detected. Unsetting the env vars leads to this, usually.

Could you elaborate what system you are using? (OS, nixpkgs revision/release, user-only nix installation or daemon-based nix installation)
