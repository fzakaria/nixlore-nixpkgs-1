From: "matttbe" <matttbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mptcpd: init at 0.13
Date: Mon, 06 Jan 2025 11:34:47 +0000
Message-ID: <355928.c2572928435@nixpkgs.nixlore.dev>
In-Reply-To: <355928@nixpkgs.nixlore.dev>
References: <355928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355928#issuecomment-2572928435
X-GitHub-Login: matttbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto: thank you for having checked this!

> I built "mptcpd" but the bin/ folder doesn't contain mptcpd (the main program)

By default, it should be in `<prefix>/libexec`. But I don't know how `libexecdir` is configured on NixOS.

> just `mptcpize` (that I tried to run on a curl call without success, but maybe I used it wrong).

If the kernel supports MPTCP, `libmptcpwrap.so.0.0.1` is installed at the right location (typically under `<prefix>/lib/mptcpize/`), and there are no middleboxes on the way explicitly blocking MPTCP, this command should tell you if MPTCP is supported or not:
```
mptcpize run curl https://check.mptcp.dev/ 
```
Note that it would be great to have the possibility to install only mptcpize, and not mptcpd (or not to start the service). Some people might not need `mptcpd`, e.g. if NM >= 1.40 is used, see [here](https://www.mptcp.dev/pm.html#automatic-configuration).

> mptcpd allows to select a path management (how to create TCP subflows) via a plugin system so it would be nice to have at least one of them (I found 2 in the plugins folder anyway). https://manpages.debian.org/testing/mptcpd/mptcpd.8.en.html

Indeed, `addr_adv.so` and `sspi.so` should be built somewhere, typically installed in `<prefix>/lib/mptcpd/`
