From: "e-nikolov" <e-nikolov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clamav-freshclam.service
Date: Sun, 21 Jan 2024 06:53:10 +0000
Message-ID: <282450.c1902534143@nixpkgs.nixlore.dev>
In-Reply-To: <282450@nixpkgs.nixlore.dev>
References: <282450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282450#issuecomment-1902534143
X-GitHub-Login: e-nikolov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For your case the solution is probably to add `wants = [ "network-online.target" ]` to the clamAV service which may have been missed by that PR, e.g.

```nix
systemd.services.clamav-freshclam.wants = [ "network-online.target" ];
```
