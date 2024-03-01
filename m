From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma6: add `kcmutils` to `environment.systemPackages`
Date: Fri, 01 Mar 2024 07:02:24 +0000
Message-ID: <292400.c1972620583@nixpkgs.nixlore.dev>
In-Reply-To: <292400@nixpkgs.nixlore.dev>
References: <292400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292400#issuecomment-1972620583
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has nothing to do with wacom tablets. Currently, on NixOS there is a bug in Plasma 6 where any KDE app that uses KCM doesn't function properly when attempting to configure them. This can be reproduced very easily with KRunner when attempting to press this button (see screenshot).

![image](https://github.com/NixOS/nixpkgs/assets/4532582/2184e9d2-659c-4382-b7f5-6221055eb325)

This is due to `kcmshell6` being missing from the `PATH`, which is provided by the `kcmutils` package.
