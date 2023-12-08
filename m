From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd functions changed or broken running networkd and NixOS 23.11
Date: Fri, 08 Dec 2023 16:02:31 +0000
Message-ID: <272426.c1847447910@nixpkgs.nixlore.dev>
In-Reply-To: <272426@nixpkgs.nixlore.dev>
References: <272426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272426#issuecomment-1847447910
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In that case, the glibc client code fallbacks to the "local" NSS mechanism. IE. it directly loads the host NSS module to the program address space.

The problem is. in this fallback it is only able to read the NSS modules provided by glibc; so the `nss_resolve` module isn't loaded. If you  disable nscd you won't get any of the NSS modules that systemd ships

Disabling nscd is the same as disabling resolved completely
