From: "kindlyway" <kindlyway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ntfy-sh: Does not work after enabling
Date: Thu, 03 Sep 2026 14:23:15 +0000
Message-ID: <380598.c5527219231@nixpkgs.nixlore.dev>
In-Reply-To: <380598@nixpkgs.nixlore.dev>
References: <380598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380598#issuecomment-5527219231
X-GitHub-Login: kindlyway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adding 
```
systemd.services.ntfy-sh.serviceConfig.ReadWritePaths = lib.mkAfter [
  "/var/lib/ntfy"
];
```
seems to have worked for me
