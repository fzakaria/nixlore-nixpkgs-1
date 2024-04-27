From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] movim: include authentication patch & remove parallel dependency
Date: Sat, 27 Apr 2024 14:02:16 +0000
Message-ID: <307130.c2080732932@nixpkgs.nixlore.dev>
In-Reply-To: <307130@nixpkgs.nixlore.dev>
References: <307130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307130#issuecomment-2080732932
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I ran run test … because of

```
       > Adding rules for package /nix/store/x18db7drl4qjabdydpr8rx1bfi3rcfan-extra-udev-rules
       > Copying /nix/store/x18db7drl4qjabdydpr8rx1bfi3rcfan-extra-udev-rules/etc/udev/rules.d/99-local.rules to /nix/store/v1kghydhf9ph8s7vr5kvvfhcqscrrprr-udev-rules/99-local.rules
       > Adding rules for package /nix/store/dwicd4bf24xd468naa68kmzilc2sb0yp-extra-hwdb-file
       > Checking that all programs called by relative paths in udev rules exist in /nix/store/y6mag03hj8b2hnlcj682xvp2aid7yg7y-systemd-255.4/lib/udev... OK
       > Checking that all programs called by absolute paths in udev rules exist... grep: warning: stray \ before /
       > FAIL
       > /bin/sh is called in udev rules but is not executable or does not exist
```

This does not seem at all relevant, but I added `pkgs.writeShellScript`. I tried to overlay, but `parallel` in the NixOS module code meant I couldn’t *just* overlay this patch.
