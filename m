From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus broker errors "ignoring duplicate name"
Date: Fri, 21 Aug 2026 03:49:51 +0000
Message-ID: <303078.c5364961872@nixpkgs.nixlore.dev>
In-Reply-To: <303078@nixpkgs.nixlore.dev>
References: <303078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303078#issuecomment-5364961872
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you actually get that to work? I notice it's commented out in your public nix config, and didn't work for me (not sure why). According to the [this](https://github.com/systemd/systemd/issues/31113) `LogFilterPatterns` isn't supported by user services, so the second part definitely won't work iiuc.

@fidgetingbits, you're absolutely right, it doesn't work. It seems after I applied it I simply didn't check if it works, so sorry for misleading info. However, by design it had to.
Nonetheless, it was a workaround and the solution in https://github.com/NixOS/nixpkgs/pull/549241 seems to be a proper one, if we still want `services.dbus.packages` to include `system.path`, while also adding packages to it in modules.
However, I personally don't like the concept of `system.path` as a "garbage" collector and think it'd be better if packages themselves were managing what to put in, e.g. `/share`, add to `$PATH` and DBus, etc. But this would require a major changes in package API, so I don't even dream of that.
