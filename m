From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.9.12 -> 1.9.13
Date: Sat, 10 Feb 2024 08:57:36 +0000
Message-ID: <287512.c1936942074@nixpkgs.nixlore.dev>
In-Reply-To: <287512@nixpkgs.nixlore.dev>
References: <287512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287512#issuecomment-1936942074
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should probebly also include a
> ```
> imports = [(mkRenamedOptionModule [ "services" "fwupd" "enableTestRemote" ] [ "services" "fwupd" "daemonSettings" "TestDevices" ])];
> ```

No one should be using this option, it's only useful for automated tests and its only usage site should be in the NixOS VM test.

This is not the setting that you use to enable the lvfs-testing remote, you'd use `extraRemotes` for that.

So I don't think it's necessary to maintain backwards compatibility for this.
