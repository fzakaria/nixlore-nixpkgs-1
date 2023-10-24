From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: GNOME Settings Power Mode doesn't do anything?
Date: Tue, 24 Oct 2023 17:30:27 +0000
Message-ID: <263008.c1777703664@nixpkgs.nixlore.dev>
In-Reply-To: <263008@nixpkgs.nixlore.dev>
References: <263008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263008#issuecomment-1777703664
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was stuck like this:

```
$ powerprofilesctl 
* performance:
    Driver:     intel_pstate
    Degraded:   no

  balanced:
    Driver:     intel_pstate

  power-saver:
    Driver:     intel_pstate
```

(Changing modes in the GUI didn't change this output.)

However, after a reboot it started working!

Some things I've been doing lately that needs revisiting:
* I removed `powerManagement.cpuFreqGovernor = lib.mkDefault "powersave";`, following fb602e5608735f7cb427226f0d2ea539b5129cc2. So after the reboot I did not have that NixOS option set.
* Before the reboot I used `cpupower` to manually change CPU scaling governors. This is the same tool as NixOS uses as backend for `powerManagement.cpuFreqGovernor`. I wonder if using `cpupower` or the NixOS option breaks the GNOME Settings Power Mode GUI/service?
