From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: link user-generators
Date: Mon, 03 Jun 2024 09:27:53 +0000
Message-ID: <316168.rc1624109652@nixpkgs.nixlore.dev>
In-Reply-To: <316168.rc1623645484@nixpkgs.nixlore.dev>
References: <316168@nixpkgs.nixlore.dev> <316168.rc1623645484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316168#discussion_r1624109652
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman/default.nix b/nixos/tests/podman/default.nix
> @@ -1,5 +1,22 @@
>  import ../make-test-python.nix (
> -  { pkgs, lib, ... }: {
> +  { pkgs, lib, ... }:

`nix-locate` gives us this output:

```
~ ➜  nix-locate --top-level user-generators/
systemd.out                                      36,744 x /nix/store/9cxd17xnmw0bi8n4nf722ysqj2bjlh8s-systemd-255.4/lib/systemd/user-generators/systemd-xdg-autostart-generator
systemdMinimal.out                               36,744 x /nix/store/yhnhwqm09w9302rx24804i67jfp8ar4h-systemd-minimal-255.4/lib/systemd/user-generators/systemd-xdg-autostart-generator
systemdUkify.out                                 36,744 x /nix/store/swdvrw38ah73lbvklr972kfjw540r3df-systemd-255.4/lib/systemd/user-generators/systemd-xdg-autostart-generator
podman.out                                            0 s /nix/store/cppmivpa5ipbl56nlvnm1cwm3iq0vpzz-podman-5.0.3/lib/systemd/user-generators/podman-user-generator
```

I'm not sure about `systemd-xdg-autostart-generator` too.
