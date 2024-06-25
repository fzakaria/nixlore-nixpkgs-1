From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing preLVM LUKS devices should not be a fatal error in initrd stage1
Date: Tue, 25 Jun 2024 12:11:28 +0000
Message-ID: <322295.c2188772875@nixpkgs.nixlore.dev>
In-Reply-To: <322295@nixpkgs.nixlore.dev>
References: <322295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322295#issuecomment-2188772875
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't know until just now that `crypttabExtraOpts` existed, because it's declared with `visible = false` so it's excluded from documentation. But anyway, that won't work, because the init script is running commands such as

```sh
wait_target "device" /dev/disk/by-uuid/b50f7a53-c56c-4050-b093-8da80be683df || die "/dev/disk/by-uuid/b50f7a53-c56c-4050-b093-8da80be683df is unavailable"
```

to check that the device it's trying to luksOpen exists before it ever gets to invoking cryptsetup. Also, `nofail` is designed to never block and is only compatible with keyfiles, not with manual password entry; see https://github.com/systemd/systemd/issues/27321.
