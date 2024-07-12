From: "qlexqndru" <qlexqndru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use fingerprint for reader `10a5:9800`
Date: Fri, 12 Jul 2024 11:26:27 +0000
Message-ID: <324624.c2225370110@nixpkgs.nixlore.dev>
In-Reply-To: <324624@nixpkgs.nixlore.dev>
References: <324624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324624#issuecomment-2225370110
X-GitHub-Login: qlexqndru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closest I got it working for me is with this method

```
services.fprintd = let
  libfprint-tod = pkgs.libfprint.overrideAttrs (_: rec {
    pname = "libfprint-tod";
    version = "1.94.7+tod1";
    src = pkgs.fetchFromGitLab {
    domain = "gitlab.freedesktop.org";
    owner = "3v1n0";
    repo = "libfprint";
    rev = "v${version}";
    sha256 = "sha256-rtkZ1q5A8MxaDjrdVCqLUUuA6v1ob07v95/U9wV+ydk=";
   };
 });
in {
  enable = true;
  package = pkgs.fprintd.override { libfprint = libfprint-tod; };
  tod = {
    enable = true;
    driver = pkgs.libfprint-2-tod1-goodix-550a.override { libfprint-tod = libfprint-tod; };
   };
 };
```

with the result:
```
~ ❯ sudo fprintd-enroll                                                                                            ⏎
Using device /net/reactivated/Fprint/Device/0
Enrolling right-index-finger finger.
Enroll result: enroll-unknown-error
```

everything else, even the methods you provided, only show me this: 
```
~ ❯ sudo fprintd-enroll
[sudo] password for qlexqndru: 
Impossible to enroll: GDBus.Error:net.reactivated.Fprint.Error.NoSuchDevice: No devices available
```

I really have no idea anymore, what else can I do, maybe you have some ideas or suggestions? I will be very grateful 

Edit: 
- I have a Lenovo E14 gen 5 
- and the driver is: 27c6:550a Shenzhen Goodix Technology Co.,Ltd. FingerPrint
