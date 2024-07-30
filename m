From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bump fprintd-tod and libfprintd-tod
Date: Tue, 30 Jul 2024 15:05:22 +0000
Message-ID: <328139.c2258578971@nixpkgs.nixlore.dev>
In-Reply-To: <328139@nixpkgs.nixlore.dev>
References: <328139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328139#issuecomment-2258578971
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have finally managed to test this change on my laptop an everything works perfectly:
```
~ ❯ which -s fprintd-list
/run/current-system/sw/bin/fprintd-list -> /nix/store/cchckjb1aargfgfwbna85nsyn9qk840s-fprintd-tod-1.94.3/bin/fprintd-list
~ ❯ fprintd-verify
Using device /net/reactivated/Fprint/Device/0
Listing enrolled fingers:
 - #0: right-index-finger
Verify started!
Verifying: right-index-finger
Verify result: verify-match (done)
~ ❯ fprintd-list ymatsiuk
found 1 devices
Device at /net/reactivated/Fprint/Device/0
Using device /net/reactivated/Fprint/Device/0
Fingerprints for user ymatsiuk on Goodix Fingerprint Sensor 53xc (press):
 - #0: right-index-finger
```
