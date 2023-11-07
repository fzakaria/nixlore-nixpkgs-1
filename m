From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wsjtx, js8call: unvendor hamlib
Date: Tue, 07 Nov 2023 00:16:20 +0000
Message-ID: <265897.c1797068827@nixpkgs.nixlore.dev>
In-Reply-To: <265897@nixpkgs.nixlore.dev>
References: <265897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265897#issuecomment-1797068827
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested building wsjtx and js8call with these changes. Both work!

The one thing that is odd is in the hamlib-wsjtx the 4.3.1 version is called for from the SF repo, the superbuild tarball for 2.6.1 seems to have 4.5.4 if I'm not mistaken. 
![image](https://github.com/NixOS/nixpkgs/assets/11077277/11a089e8-1998-496e-af0e-fbd8d6aeea41)

Either way definitely better than before with the js8call issue when built with hamlib3. 

The one odd thing is there is still a small delay which I don't remember my time with js8 on debian. I have a similar issue in wsjtx but I've had hundreds of successful contacts on FT8 regardless at the QTH and out in POTA's. It just seems to be more noticeable in js8. Could just be a timesync/chrony issue as I believe in wsjtx at least I've seen it correct itself. 

Adding screenshots in an edit to show timesync issue, just using a signalstick inside for testing so no traffic displayed. But the double green lines show the delay I mention.

Current WSJTX "superbuild" (hamlib 4.5.4 ?)
![Screenshot_20231106_190518](https://github.com/NixOS/nixpkgs/assets/11077277/84aea0ea-510b-48bb-a17b-d57c52dbf108)

WSJTX Unvendored (hamlib 4.3.1)
![Screenshot_20231106_190744](https://github.com/NixOS/nixpkgs/assets/11077277/b2d5ae52-a762-4714-a71e-89edf87017c3)

JS8Call Unvendored (hamlib 4.3.1)
![Screenshot_20231106_190951](https://github.com/NixOS/nixpkgs/assets/11077277/10bc150e-8ecd-477e-b21b-44201597710b)

**Update:**

After a proper reboot, it all fails again. My nix-build -A wsjtx and js8call worked, and then after nixos-rebuild switch against the git nixpkgs with these changes it also worked but now a full reboot I can no longer preform actions in either wsjtx or js8call. My guess is build vs. runtime... somehow?
