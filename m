From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/distccd: enabling the `zeroconf` option causes the service to fail
Date: Thu, 20 Feb 2025 23:44:15 +0000
Message-ID: <383780.c2672960464@nixpkgs.nixlore.dev>
In-Reply-To: <383780@nixpkgs.nixlore.dev>
References: <383780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383780#issuecomment-2672960464
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a workaround:
```
  services.avahi.enable = true;
  services.avahi.publish.enable = true;
  services.avahi.publish.userServices = true;
```
Should these options be enabled automatically when `zeroconf = true`? Or otherwise maybe a reference be added in the docs?
