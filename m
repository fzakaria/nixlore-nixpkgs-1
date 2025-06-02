From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: systemd-resolved Detected conflict on hostname
Date: Mon, 02 Jun 2025 04:44:13 +0000
Message-ID: <412777.c2928725813@nixpkgs.nixlore.dev>
In-Reply-To: <412777@nixpkgs.nixlore.dev>
References: <412777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412777#issuecomment-2928725813
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That working config I supplied was still broken.

Retry:

```
  services.resolved.enable = true;
  services.resolved.extraConfig = ''
    MulticastDNS = resolve
  '';
  services.avahi.enable = true;
```

So far seems to be OK, but only tested on one box. Automatically checking this may not be so easy. Although maybe there should be a proper option for MulticastDNS like llmnr.
