From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluetooth.target is enabled even hardware.bluetooth.enable is false
Date: Thu, 15 Aug 2024 19:11:56 +0000
Message-ID: <333885.c2292021487@nixpkgs.nixlore.dev>
In-Reply-To: <333885@nixpkgs.nixlore.dev>
References: <333885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333885#issuecomment-2292021487
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hardware.bluetooth.enable enables user space services and do not alter the udev configuration. You have a bluetooth device, which fits to following udev rude:
https://github.com/systemd/systemd/blob/main/rules.d/99-systemd.rules.in#L60

This leads a to device unit file, which depends on bluetooth.target.

I do not see, why we should patch a udev rule, which is installed on all distributions. Any patch can cause side effects, which leads to possible other problems.
