From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uptime-kuma: attempt to write a readonly database
Date: Mon, 09 Dec 2024 18:21:45 +0000
Message-ID: <363663.c2529006896@nixpkgs.nixlore.dev>
In-Reply-To: <363663@nixpkgs.nixlore.dev>
References: <363663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363663#issuecomment-2529006896
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yea, i tried cleaning out the nix store but still getting the same issue

Manually running 
```
sudo chmod 644 /var/lib/uptime-kuma/kuma.db
```
or setting
```nix
systemd.tmpfiles.rules = [
  "f /var/lib/uptime-kuma/kuma.db 0644 - - -"
];
```
solves this though
