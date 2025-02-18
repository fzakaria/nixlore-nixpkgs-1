From: "am-on" <am-on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/test-driver: fix reading command output for other distros
Date: Tue, 18 Feb 2025 07:10:10 +0000
Message-ID: <382260.c2664786047@nixpkgs.nixlore.dev>
In-Reply-To: <382260@nixpkgs.nixlore.dev>
References: <382260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382260#issuecomment-2664786047
X-GitHub-Login: am-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Ubuntu VM, the stderr is sent to `/dev/ttyS0` for normal commands. When using `sudo` this changes to `/dev/pts/0`.

### Normal command
```
bash -c 'echo $$; ls -l /proc/$$/fd'
```

```
lr-x------ 1 root root 64 Feb 18 06:10 0 -> /dev/hvc0
l-wx------ 1 root root 64 Feb 18 06:10 1 -> pipe:[20942]
l-wx------ 1 root root 64 Feb 18 06:10 2 -> /dev/ttyS0
lr-x------ 1 root root 64 Feb 18 06:10 3 -> /proc/664/fd
```

### Using `sudo`
```
sudo bash -c 'echo $$; ls -l /proc/$$/fd
```

```
lrwx------ 1 root root 64 Feb 18 06:10 0 -> /dev/pts/0
l-wx------ 1 root root 64 Feb 18 06:10 1 -> pipe:[20943]
lrwx------ 1 root root 64 Feb 18 06:10 2 -> /dev/pts/0
lr-x------ 1 root root 64 Feb 18 06:10 3 -> /proc/670/fd
```

---

This can be changed in Ubuntu VM by setting:

```bash
sudo bash -c 'echo -e "Defaults !requiretty\\nDefaults !use_pty" > /etc/sudoers.d/disable-pty \
&& visudo -cf /etc/sudoers.d/disable-pty \
&& chmod 440 /etc/sudoers.d/disable-pty'
```

As a general solution the changes in this PR makes the code more reliable for different distros.
