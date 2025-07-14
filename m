From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.broadcom_sta: add fixes, patches for kernel 6.15, and security notices
Date: Mon, 14 Jul 2025 14:21:25 +0000
Message-ID: <421163.c3069799136@nixpkgs.nixlore.dev>
In-Reply-To: <421163@nixpkgs.nixlore.dev>
References: <421163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421163#issuecomment-3069799136
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a little bit more research into this unmaintained notice and in my research I discovered there are a couple CVE's for this driver which most likely affect it:

https://www.cve.org/CVERecord?id=CVE-2019-9502
https://www.cve.org/CVERecord?id=CVE-2019-9501

I don't think Broadcom has addressed these, the most recent update broadcom has made to the driver was in 2015, which is well before the [initial disclosure date](https://blog.quarkslab.com/reverse-engineering-broadcom-wireless-chipsets.html#disclosure%20timeline).

I'm not sure if the patches that are applied from rpmfusion mitigate the above vulnerabilities or not, I'm not a cybersecurity expert nor a kernel dev, but from a skim of the commit messages and patches, none of them appear to address the CVE's (aside from potentially [this one](https://github.com/rpmfusion/wl-kmod/blob/master/wl-kmod-033_disable_objtool_add_warning_unmaintained.patch)?) so I can only assume that they don't.
