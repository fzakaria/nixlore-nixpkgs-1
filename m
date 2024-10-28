From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: avoid restarts and reload whenever possible
Date: Mon, 28 Oct 2024 22:15:24 +0000
Message-ID: <349604.c2442775705@nixpkgs.nixlore.dev>
In-Reply-To: <349604@nixpkgs.nixlore.dev>
References: <349604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349604#issuecomment-2442775705
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrt the dependency on the acme services, perhaps you could factor out the dependencies on the `acme-finished.target`s so that it is on the reload service (nginx-config-reload.service) rather than the main service? I would be curious if [removing this line](https://github.com/NixOS/nixpkgs/blob/f2f325db4db75429056394863539d8f7d89d91fc/nixos/modules/services/web-servers/nginx/default.nix#L1239) causes the acme test suite to fail or not. If it doesn't, that might be an easy win, but I probably had my reasons for adding it ;)
