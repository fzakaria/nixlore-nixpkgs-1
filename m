From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: In package `libfprint-2-tod1-broadcom`, `update-fw.py` is broken due to `glib` > `gobject-introspection` breaking change
Date: Mon, 18 Nov 2024 20:18:02 +0000
Message-ID: <343134.c2484045226@nixpkgs.nixlore.dev>
In-Reply-To: <343134@nixpkgs.nixlore.dev>
References: <343134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343134#issuecomment-2484045226
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ahydronous

I wrapped the `update-fw.py` script locally and had a closer look what it actually does. As far as I can see, the script just triggers the fingerprint driver once, causing it to load the updated firmware (the broadcom driver bundles the firmware update and seems to install it automatically when loaded). Thus, one can achieve the same effect as the script by a simple reboot, at least according to [the driver's changelog](https://git.launchpad.net/~oem-solutions-engineers/libfprint-2-tod1-broadcom/+git/libfprint-2-tod1-broadcom/tree/debian/changelog?h=jammy-staging#n40).

So I would actually assume that the driver should have automatically updated your firmware after a reboot. If you're still having problem with this hardware, it must be some other issue. Can you let me know if it's currently working? If not, we can try to figure out whether the problem is really the firmware or something else.

Concerning bundling the script: I'm reluctant to add the `update-fw.py` script to the bundle. It adds quite some dependencies (python3, glib, …), effectively doubling the closure size. Given that the same can be achieved with a simple reboot, this seems too much overhead.
