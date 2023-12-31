From: "antheas" <antheas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Sun, 31 Dec 2023 08:52:35 +0000
Message-ID: <277661.c1872872083@nixpkgs.nixlore.dev>
In-Reply-To: <277661@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#issuecomment-1872872083
X-GitHub-Login: antheas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have replicated the issue when the playstation driver is loaded but the udev rules are invalid. So the playstation driver is irrelevant. The udev rules do not install properly.

You can reference the hidraw# number from dmesg and do:
```bash
chmod 666 /dev/hidraw#
```
You will see that this fixes it temporarily after restarting steam.
