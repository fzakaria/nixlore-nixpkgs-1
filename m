From: "BaelfireNightshd" <BaelfireNightshd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ddclient: race condition (in systemd?)
Date: Wed, 04 Feb 2026 18:34:15 +0000
Message-ID: <350408.c3849099078@nixpkgs.nixlore.dev>
In-Reply-To: <350408@nixpkgs.nixlore.dev>
References: <350408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350408#issuecomment-3849099078
X-GitHub-Login: BaelfireNightshd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am still facing this issue with 25.05. It seems to occur every time I have larger updates. Also, while looking into other packages and issues I found the same problem for `glance` here: [#409348](https://github.com/NixOS/nixpkgs/issues/409348)

In that thread in October (after you replied), someone realized that you can fix it by having `systemd.services.<service_name>.serviceConfig.Restart = "on-failure";` in the config. Would it be possible to implement this in the ddclient nix package?
