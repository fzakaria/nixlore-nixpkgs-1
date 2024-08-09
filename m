From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could not start systemd-vconsole-setup.service during boot
Date: Fri, 09 Aug 2024 10:08:19 +0000
Message-ID: <312452.c2277609139@nixpkgs.nixlore.dev>
In-Reply-To: <312452@nixpkgs.nixlore.dev>
References: <312452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312452#issuecomment-2277609139
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm affected by the same problem on a couple of servers since I've upgraded them to 24.05. Here is all the log I've got:
```
Aug 08 16:53:25 meti systemd[1]: Starting Virtual Console Setup...
Aug 08 16:53:25 meti systemd[1]: Finished Virtual Console Setup.
Aug 08 17:28:02 meti systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
Aug 08 17:28:02 meti systemd[1]: Stopped Virtual Console Setup.
Aug 08 17:28:08 meti systemd[1]: Starting Virtual Console Setup...
Aug 08 17:28:08 meti systemd-vconsole-setup[2554832]: Failed to lock /dev/console: Input/output error
Aug 08 17:28:08 meti systemd[1]: systemd-vconsole-setup.service: Main process exited, code=exited, status=1/FAILURE
Aug 08 17:28:08 meti systemd[1]: systemd-vconsole-setup.service: Failed with result 'exit-code'.
Aug 08 17:28:08 meti systemd[1]: Failed to start Virtual Console Setup.
Aug 08 17:28:10 meti systemd[1]: Starting Virtual Console Setup...
Aug 08 17:28:10 meti systemd-vconsole-setup[2555378]: Failed to lock /dev/console: Input/output error
Aug 08 17:28:10 meti systemd[1]: systemd-vconsole-setup.service: Main process exited, code=exited, status=1/FAILURE
Aug 08 17:28:10 meti systemd[1]: systemd-vconsole-setup.service: Failed with result 'exit-code'.
Aug 08 17:28:10 meti systemd[1]: Failed to start Virtual Console Setup.
-- Boot 7864e5f19ead4ce08a0043754f4e78c5 --
Aug 08 18:01:36 meti systemd[1]: Starting Virtual Console Setup...
Aug 08 18:01:36 meti systemd[1]: systemd-vconsole-setup.service: Main process exited, code=exited, status=1/FAILURE
Aug 08 18:01:36 meti systemd[1]: systemd-vconsole-setup.service: Failed with result 'exit-code'.
Aug 08 18:01:37 meti systemd[1]: Failed to start Virtual Console Setup.
Aug 08 18:01:37 meti systemd[1]: Starting Virtual Console Setup...
Aug 08 18:01:37 meti systemd-vconsole-setup[1328]: Failed to lock /dev/console: Input/output error
Aug 08 18:01:37 meti systemd[1]: systemd-vconsole-setup.service: Main process exited, code=exited, status=1/FAILURE
Aug 08 18:01:37 meti systemd[1]: systemd-vconsole-setup.service: Failed with result 'exit-code'.
Aug 08 18:01:37 meti systemd[1]: Failed to start Virtual Console Setup.
```

Not much to say, rather than investigate if this `vconsole-setup` service is a new stuff? what does this do?
