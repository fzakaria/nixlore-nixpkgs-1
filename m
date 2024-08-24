From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.tmp.cleanOnBoot` is `false` by default, whereas user expectation is that NixOS cleans on boot (`true`).
Date: Sat, 24 Aug 2024 10:53:34 +0000
Message-ID: <336089.c2308353273@nixpkgs.nixlore.dev>
In-Reply-To: <336089@nixpkgs.nixlore.dev>
References: <336089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336089#issuecomment-2308353273
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are totally right!
I did a quick bit of searching and I found a little blurb on lobste.rs. that I edited for better use
```
boot = {
  tmp.useTmpfs = true;
};
systemd.services.nix-daemon = {
  environment.TMPDIR = "/var/tmp";
};
```
With this, everything uses `tmpfs`, except for the nix-daemon which will still use `/var/tmp` for building.
