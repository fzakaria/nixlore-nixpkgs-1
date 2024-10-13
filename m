From: "yadobler" <yadobler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: remove icon due to hash mismatch
Date: Sun, 13 Oct 2024 15:12:15 +0000
Message-ID: <348232.c2409016202@nixpkgs.nixlore.dev>
In-Reply-To: <348232@nixpkgs.nixlore.dev>
References: <348232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348232#issuecomment-2409016202
X-GitHub-Login: yadobler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We sometimes use the internet archive or related services to pull a snapshot of things that keep changing, that might be a good alternative.
> 
> I see actually that there's an archive service url inside already. What if only that one is kept?

I believe right now the first url retrieves the 404 page (which is causing the different `SHA256`), while the second one (archive) times out.

> due to the [attack](https://www.theverge.com/2024/10/9/24266419/internet-archive-ddos-attack-pop-up-message) on them) for the time being, until we can mirror the new icon again.

hm I just realised something. The installation packages are also [sourcing from archive](https://github.com/yadobler/nixpkgs/blob/patch-1/pkgs/by-name/id/ida-free/srcs.json). I just tried using this patch and it does error out as expected:
```
curl: (28) Failed to connect to web.archive.org port 443 after 135261 ms: Could not connect to server
error: cannot download idafree84_linux.run from any mirror
```
