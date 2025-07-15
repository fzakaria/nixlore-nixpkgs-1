From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libgpiod: please consider adding (optionally?) build of gpio-manager + cli
Date: Tue, 15 Jul 2025 14:42:10 +0000
Message-ID: <425457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425457
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relatively recent libgpiod includes a dbus-based daemon and cli utility for setting gpios in a persistent way after client process exit - this would be really handy for shell scripting etc., and would replace the functionality that's been lost now the deprecated sysfs gpio driver has been removed from the kernel.

Looking at upstream code, it seems `--with-dbus` needs passing to configure, and this is not the default:
https://github.com/brgl/libgpiod/blob/d76bfcc2932ed9b85d4ec33cb020756a4c7da771/configure.ac#L249-L253

I'm not yet sure what extra build-deps are required or what this would do to the runtime closure size, but I will investigate if/when I get some free time. Alternatively it could at least be made an overrideable option?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425457
