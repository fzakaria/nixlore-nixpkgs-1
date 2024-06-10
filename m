From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error 'Timed out waiting for device' on boot using `boot.initrd.systemd.enable = true`
Date: Mon, 10 Jun 2024 16:20:56 +0000
Message-ID: <306645.c2158807929@nixpkgs.nixlore.dev>
In-Reply-To: <306645@nixpkgs.nixlore.dev>
References: <306645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306645#issuecomment-2158807929
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be due to the fact that you had a failed resume from hibernation at boot, so you had a hibernate entry in your efivarfs.

Try: `ls /sys/firmware/efi/efivars/ | grep HibernateLocation`. You should see something like `HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67` (the uuid should be different, but may not be similar to the device waited for)

If you see it, just remove it and reboot:

```
# chattr -i /sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67
# rm /sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67
```

Also see https://bbs.archlinux.org/viewtopic.php?id=293940

I'm not sure if we can handle it better, so just leave it here as is.
