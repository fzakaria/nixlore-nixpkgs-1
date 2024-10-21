From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Plasma Ksplash stuck
Date: Mon, 21 Oct 2024 08:55:36 +0000
Message-ID: <350182.c2426037060@nixpkgs.nixlore.dev>
In-Reply-To: <350182@nixpkgs.nixlore.dev>
References: <350182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350182#issuecomment-2426037060
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ksplash service is broken

```# /run/current-system/sw/share/systemd/user/plasma-ksplash-ready.service
[Unit]
Description=KSplash "ready" Stage
Wants=plasma-core.target
After=plasma-core.target
PartOf=graphical-session.target

[Service]
Type=oneshot
ExecStart= --session --reply-timeout=1 --type=method_call --dest=org.kde.KSplash /KSplash org.kde.KSplash.setStage string:ready
Slice=session.slice
```
