From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Battery drains quickly in s2idle sleep mode
Date: Tue, 02 Apr 2024 23:04:31 +0000
Message-ID: <299464.c2033258951@nixpkgs.nixlore.dev>
In-Reply-To: <299464@nixpkgs.nixlore.dev>
References: <299464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299464#issuecomment-2033258951
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I tried to add
```
boot.kernelParams = [ "mem_sleep_default=deep" ];
```
and after a reboot, the system goes to deep mode:
```
avril 03 00:31:06 bestos kernel: PM: suspend entry (deep)
```
(see https://discourse.nixos.org/t/since-upgrade-my-laptop-does-not-go-to-sleep-when-closing-the-lid/42243/4 and https://www.kernel.org/doc/Documentation/power/states.txt to see the difference beween deep mode and s2idle, long story short, s2idle is more "modern" but fundamentally drains battery as it allows the computer to check mails etc while being in sleep mode)

Dell seems to slowly disable deep mode at the firmware level, so on more modern laptops this might not work, in which case it seems to quite fundamentally drain battery (apparently Windows wants a more phone-like experience on laptops, where we can receive messages/emails even when in sleep mode…):

> The S3 deep sleep mode is not available on the XPS 13 9310. This is by design.
>
> When using a Dell Ubuntu image, the battery discharge issue was resolved with kernel update to 5.8. However, there will be some amount of battery discharge due to the Connected / Modern Standby feature. If there are any issues with battery draining with the **Dell Ubuntu image**, reply to the private messages sent to you by the [DELL-Cares](https://www.dell.com/community/user/viewprofilepage/user-id/3456804) agent on your unique case number with the Service Tag, issue, etc.

which is the official Dell answer to this issue https://www.dell.com/community/en/conversations/xps/xps-13-9310-ubuntu-deep-sleep-missing/647f8daff4ccf8a8dee4f308?page=3 Some people [here](https://bugzilla.kernel.org/show_bug.cgi?id=211879) reported fixes when enabling AHCI drive instead of RAID in BIOS.

What I don't undersand, yet, is why sometimes the battery drains like 20% a night, and why sometimes it's 100%… it seems like this occurs often after disconnecting my laptop from a screen, or maybe the wifi network matters… Anyway, hopefully the above fix works!
