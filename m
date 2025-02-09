From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: try more OCR options
Date: Sun, 09 Feb 2025 13:19:06 +0000
Message-ID: <375504.c2646300173@nixpkgs.nixlore.dev>
In-Reply-To: <375504@nixpkgs.nixlore.dev>
References: <375504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375504#issuecomment-2646300173
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bisected why `nixosTests.systemd-timesyncd` started to fail, leading me here:
```
5b434ed807f21919be5c612c5530613f11c3f604 is the first bad commit
commit 5b434ed807f21919be5c612c5530613f11c3f604 (HEAD)
Author: K900 <me@0upti.me>
Date:   Tue Jan 21 14:16:04 2025 +0300

    nixos/lib/test-driver: try more OCR options
    
    The current setup is really weird and definitely wrong for many cases
    because it inverts the colors of the image, which is never a good idea
    for GUIs. So, try to OCR three different times: once on the source image,
    once with processing, and once with processing but no negation.
    
    This should hopefully make things work at least somewhat better for GUIs.

 nixos/lib/test-driver/src/test_driver/machine.py | 86 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++---------------------
 1 file changed, 65 insertions(+), 21 deletions(-)
```
