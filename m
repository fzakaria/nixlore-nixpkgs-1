From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spider: init at 2.33.11
Date: Tue, 18 Mar 2025 14:51:25 +0000
Message-ID: <389848.c2733543171@nixpkgs.nixlore.dev>
In-Reply-To: <389848@nixpkgs.nixlore.dev>
References: <389848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389848#issuecomment-2733543171
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems to be the case.
I haven't changed anything since installing nix, but `nix-info -m` shows sandbox: no

I tried enabling it with the following:
1. export NIX_SANDBOX=1
2. add `sandbox = true` to  `/etc/nix/nix.conf`

Neither have changed sandbox to true
Last thing I found was adding `--option sandbox true` to `nix-build`, but it gives an error:
```
warning: Ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
```
I'm guessing I should add those failing tests to checkFlags list.
Is there a way to enable sandbox on darwin? I don't understand why it's not enabled by default.

EDIT: Need to reboot system for changes to `/etc/nix/nix.conf` to take effect!
