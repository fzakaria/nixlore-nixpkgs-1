From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: Set SidebandSocketPath to a user-writable path in `/run`
Date: Mon, 27 Nov 2023 19:11:05 +0000
Message-ID: <270465.rc1406630626@nixpkgs.nixlore.dev>
In-Reply-To: <270465.rc1406627934@nixpkgs.nixlore.dev>
References: <270465@nixpkgs.nixlore.dev> <270465.rc1406627934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270465#discussion_r1406630626
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -394,6 +394,9 @@ in {
>              modules = [nvidia_x11.bin];
>              display = !offloadCfg.enable;
>              deviceSection =
> +              ''
> +                Option "SidebandSocketPath" "/run/nvidia-xdriver/"

Yes, I did.

```
$ ls -la /run/nvidia-xdriver/
total 0
drwxrwx---  2 root   users  60 Nov 27 10:45 .
drwxr-xr-x 19 root   root  500 Nov 27 10:45 ..
srwxrwxrwx  1 philip users   0 Nov 27 10:45 nvidia-xdriver-e4f55ec7
```

Since the docs claim that the default is `/var/run`, you can glimpse that it's actually a directory desired here.
