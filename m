From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] systemd: add sysupdated
Date: Sat, 12 Jul 2025 19:13:05 +0000
Message-ID: <424101.rc2202880231@nixpkgs.nixlore.dev>
In-Reply-To: <424101.patch.61d37d773358@nixpkgs.nixlore.dev>
References: <424101@nixpkgs.nixlore.dev> <424101.patch.61d37d773358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424101#discussion_r2202880231
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-sysupdate.nix b/nixos/tests/systemd-sysupdate.nix
> @@ -62,7 +62,8 @@ in
>    testScript = ''
>      server.wait_for_unit("nginx.service")
>  
> -    target.succeed("systemctl start systemd-sysupdate")

The toplevel comment still says:

```
# This test does not rely on the `systemd.timer` units provided by the
# `systemd-sysupdate` module but triggers the `systemd-sysupdate` service
# manually to make the test more robust.
```

We don't trigger the service manually, but use `updatectl`. This comment should be updated.
