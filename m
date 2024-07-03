From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `thinkfan` fails to run
Date: Wed, 03 Jul 2024 09:38:58 +0000
Message-ID: <324253.c2205580049@nixpkgs.nixlore.dev>
In-Reply-To: <324253@nixpkgs.nixlore.dev>
References: <324253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324253#issuecomment-2205580049
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, there i can see the error:
```
$ journalctl -u thinkfan
...
Jul 03 11:41:30 laptop systemd[1]: thinkfan.service: Scheduled restart job, restart counter is at 40.
Jul 03 11:41:30 laptop systemd[1]: Starting thinkfan 1.3.1...
Jul 03 11:41:30 laptop thinkfan[6746]: ERROR: /proc/acpi/ibm/thermal: No such file or directory
Jul 03 11:41:30 laptop systemd[1]: thinkfan.service: Control process exited, code=exited, status=1/FAILURE
Jul 03 11:41:30 laptop systemd[1]: thinkfan.service: Failed with result 'exit-code'.
Jul 03 11:41:30 laptop systemd[1]: Failed to start thinkfan 1.3.1.
```
```
$ cat /sys/module/thinkpad_acpi/parameters/fan_control                                           
/run/current-system/sw/bin/cat: /sys/module/thinkpad_acpi/parameters/fan_control: No such file or directory
```

> Reboot you system and it should be fixed.

That doesn't help, i forgot to include this in my initial post.

System monitors like `btop` show my cpu temperature just fine, so i don't know why `thinkfan` can't read them.
