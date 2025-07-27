From: "sswastik02" <sswastik02@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM crashes to tty after quick login
Date: Sun, 27 Jul 2025 19:28:27 +0000
Message-ID: <292980.c3124679017@nixpkgs.nixlore.dev>
In-Reply-To: <292980@nixpkgs.nixlore.dev>
References: <292980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292980#issuecomment-3124679017
X-GitHub-Login: sswastik02
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
I'm also using NixOS with SDDM.
I'm not sure if this will help, but I noticed something wierd while looking through the logs of display-manager.service. If I try to log in too quickly, `sddm-helper` receives a SIGTERM for some reason—even though it had already exited successfully after a successful authentication:
```
Auth: sddm-helper exited successfully
```
Shortly after, it exits again with the following log:
```
Auth: sddm-helper exited with 1
Signal received: SIGTERM
Stopping Display Manager...
Socket server stopping...
Socket server stopped.
display-manager.service: Deactivated successfully.
Stopped Display Manager.
display-manager.service: Consumed 122ms CPU time, 65.4M memory peak, 39.8M read from disk, 8K written to disk.

```
