From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipu6: Don't build out-of-tree driver for kernels that have it
Date: Tue, 13 Aug 2024 13:17:21 +0000
Message-ID: <331747.c2286232661@nixpkgs.nixlore.dev>
In-Reply-To: <331747@nixpkgs.nixlore.dev>
References: <331747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331747#issuecomment-2286232661
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it fails with:
```
Aug 13 16:10:15 nixcode v4l2-relayd-ipu6-pre-start[15383]: failed to create device: Inappropriate ioctl for device
```
when pre-start is doing:
```shell
v4l2loopback-ctl add -x 1 ....
```

I can also confirm that this produces the same error:
```shell
sudo v4l2loopback-ctl add
```

I have tried to unload and load the v4l2loopback the module and still same issue. Other observations: I do have /dev/video0 to /dev/video32 and all in between for some reason. Also... I am running on kernel 6.10.3
