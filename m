From: "antheas" <antheas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handheld-daemon: 1.1.0 -> 1.1.4
Date: Tue, 30 Jan 2024 10:11:39 +0000
Message-ID: <284928.c1916503163@nixpkgs.nixlore.dev>
In-Reply-To: <284928@nixpkgs.nixlore.dev>
References: <284928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284928#issuecomment-1916503163
X-GitHub-Login: antheas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can follow the steps in this file and if they work it will be fine:
https://github.com/hhd-dev/hhd/blob/c074cb0e3e13ab18fd150eb36df70044ede45038/src/hhd/controller/physical/imu.py#L415

Essentially, assume `$conf` is the mount dir.

```bash
sudo modprobe industrialio-sw-trigger
sudo modprobe iio-trig-sysfs
sudo modprobe iio-trig-hrtimer

sudo mkdir -p $conf
sudo mount -t configfs none $conf
sudo mkdir -p $conf/iio/triggers/hrtimer/hhd
```

Then at closing
```bash
sudo rmdir $conf/iio/triggers/hrtimer/hhd
```

Try running with `$conf` as `/sys/kernel/config`. Although I guess the mount command will fail if you do that.
