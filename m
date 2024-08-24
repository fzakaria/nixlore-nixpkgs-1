From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/timesyncd: allow NTP servers advertised by DHCP to be used
Date: Sat, 24 Aug 2024 09:28:06 +0000
Message-ID: <335755.c2308260372@nixpkgs.nixlore.dev>
In-Reply-To: <335755@nixpkgs.nixlore.dev>
References: <335755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335755#issuecomment-2308260372
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite my wishes, this PR breaks compatibility in few cases.

Example:
```nix
services.timesyncd = {
  servers = [];
  extraConfig = ''
    FallbackNTP=0.it.pool.ntp.org 1.it.pool.ntp.org 2.it.pool.ntp.org 3.it.pool.ntp.org
  '';
};
```

Therefore, I have added some release notes.
