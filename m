From: "GsakuL" <GsakuL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setting `$ICAInstDir/timezone` to `UTC` causes wrong timezone on Windows remote (VDA & RDP)
Date: Fri, 21 Jun 2024 13:21:21 +0000
Message-ID: <321470.c2182744333@nixpkgs.nixlore.dev>
In-Reply-To: <321470@nixpkgs.nixlore.dev>
References: <321470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321470#issuecomment-2182744333
X-GitHub-Login: GsakuL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just took a look at https://wiki.archlinux.org/title/citrix
where at `5. Troubleshooting`, the last bullet point is

`
If your timezone inside the VDI is reset to UTC when starting session from Firefox, you might need to go to about:config and set privacy.resistFingerprinting=false. This feature spoofs the browser's timezone to UTC which is then redirected to the Citrix session.
`

I do in fact use Firefox but checking, my work profile (which only ever opens the work store addresss) `about:config` reveals my `privacy.resistFingerprinting` is still/already `false`. And JavaScript seems to get valid time zone infos too:
![image](https://github.com/NixOS/nixpkgs/assets/6844160/d744ac6e-c666-46f8-87a0-2de846732a4c)
So I would not suspect Firefox in this case
