From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux_xanmod, linux_xanmod_latest: 2025-02-27
Date: Thu, 27 Feb 2025 07:26:57 +0000
Message-ID: <385377.c2687119644@nixpkgs.nixlore.dev>
In-Reply-To: <385377@nixpkgs.nixlore.dev>
References: <385377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385377#issuecomment-2687119644
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I don't think we should. According to the [original issue](https://gitlab.com/xanmod/linux/-/issues/409), not only does this affect one program (RyzenAdj), but disabling the option can also have security implications, [namely](https://cateee.net/lkddb/web-lkddb/IO_STRICT_DEVMEM.html):

> If this option is disabled, you allow userspace (root) access to all io-memory regardless of whether a driver is actively using that range. Accidental access to this is obviously disastrous, but specific access can be used by people debugging kernel drivers.

Searching around for a bit (see [flashrom docs](https://www.flashrom.org/user_docs/misc_notes.html#what-can-i-do-about-dev-mem-errors)), I think setting the `iomem=relaxed` kernel parameter will fix the original issue even with `CONFIG_IO_STRICT_DEVMEM` enabled, so people can easily use that instead if they accept the security risks.
