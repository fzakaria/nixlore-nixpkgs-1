From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix final output
Date: Sun, 16 Feb 2025 03:08:49 +0000
Message-ID: <382106.c2661212588@nixpkgs.nixlore.dev>
In-Reply-To: <382106@nixpkgs.nixlore.dev>
References: <382106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382106#issuecomment-2661212588
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'll find a workaround then. The output of stdout can't just be concatenated to the stderr output thogh, because it does not *only* print the path. Some other lines of logging are printed there too:

Last lines of stderr:
```
reloading user units for pinpox...
reloading user units for root...
restarting sysinit-reactivation.target
Done. The new configuration is
```
Meanwhile stdout prints:
```
setting up /etc...
Attaching mount /run/secrets.tmp -> /run/secrets
Moving single attached mount
/nix/store/y57bmp3gham535kk252qfb1gdqkg8jx3-nixos-system-ahorn-25.05.20250213.2ff53fe
```
I can extract the last line of the stdout, though I don't fully understand why the other three lines are printed there too.
