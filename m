From: "NireBryce" <NireBryce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu: drm:amdgpu_device_ip_resume_phase2 fails on suspend/resume
Date: Tue, 05 Mar 2024 01:46:43 +0000
Message-ID: <287586.c1977794450@nixpkgs.nixlore.dev>
In-Reply-To: <287586@nixpkgs.nixlore.dev>
References: <287586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287586#issuecomment-1977794450
X-GitHub-Login: NireBryce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Motherboard: MSI B550-A PRO

I think it's [this b550 bug](https://www.reddit.com/r/gigabyte/comments/p5ewjn/b550i_pro_ax_f13_bios_sleep_issue_on_linux/) with a fix in-thread, I found this issue while trying to solve it this time around, I'd only fixed it on manjaro previously and it solved one of the two sleep issues.

> I have a temporary fix for now. You have to disable GPP0 wakeup which is a GPP bridge to the NVMe drive in M.2 slot. Check your wakeup table using cat /proc/acpi/wakeup and look at GPP0. It should say *enabled. Using `sudo /bin/sh -c '/bin/echo GPP0 > /proc/acpi/wakeup'` you can set it to *disabled. PC should suspend normally then. 

so the way to test this is 
- `echo GPP0 > /proc/acpi/wakeup`
- `cat /proc/acpi/wakeup` 
- check for GPP0 to be disabled
- suspend
- see if you can come back

if not, repeat, with
- `echo GPP8 > /proc/acpi/wakeup`
- `cat /proc/acpi/wakeup`
- check that it stuck
- suspend
- see if you can come back

otherwise you may have to poke I think PXE0, its mentioned in thread I believe.
