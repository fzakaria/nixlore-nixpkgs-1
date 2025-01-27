From: "a-h" <a-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildImage: 'tar: temp/layer.tar: Wrote only 2048 of 10240 bytes'
Date: Mon, 27 Jan 2025 17:42:13 +0000
Message-ID: <377363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377363
X-GitHub-Login: a-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you see this error, it's likely that you've ran out of space in your TMPDIR.

Sometimes, TMPDIR on Linux will be an in-memory filesystem (RAM disk) so you won't much of it, or it will be a small partition.

Remember that Nix usually builds things using the daemon, so changing the TMPDIR environment variable in your user session won't make any difference.

As an alternative, you can create a partition on disk and point Nix to it.

```
sudo mkdir /nix/tmp
sudo chmod 1777 /nix/tmp
```

Then, create a config file to tell the Nix daemon to use it:

```
sudo vi /etc/systemd/system/nix-daemon.service.d/override.conf
``` 

And add:

```
[Service]
Environment="TMPDIR=/nix/tmp"
```

After making any changes to the Nix daemon config, you need to restart it with:

```
sudo systemctl restart nix-daemon
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377363
