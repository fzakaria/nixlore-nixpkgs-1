From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/drupal: caddy webserver uses http for virtual hosts
Date: Thu, 19 Jun 2025 20:28:38 +0000
Message-ID: <416993.c2989094127@nixpkgs.nixlore.dev>
In-Reply-To: <416993@nixpkgs.nixlore.dev>
References: <416993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416993#issuecomment-2989094127
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wordpress currently uses an HTTPS default for Caddy, so I think it would be nice if we had something like that too for Drupal. Unfortunately, there is currently no way in Caddy to automatically register for SSL certs like you can do with nginx.

I've put together a PR and I'll see about getting it merged.

Link: https://github.com/NixOS/nixpkgs/pull/418254

Note, when you use HTTPS on Caddy, you'll still need to install your own certs (https://wiki.nixos.org/wiki/SSL_Certificates), and you will still need to add the virtual host to
`etc/hosts` with

``` nix
  networking.hosts = {
  "127.0.0.1" = ["localhost" "myVirtHost.local" ...];
  };
```

Hope this helps! I'll close this out when the PR gets merged.
