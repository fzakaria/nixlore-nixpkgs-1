From: "sudoforge" <sudoforge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trezor-suite fails to see device
Date: Tue, 23 Jan 2024 14:19:30 +0000
Message-ID: <281975.c1906155244@nixpkgs.nixlore.dev>
In-Reply-To: <281975@nixpkgs.nixlore.dev>
References: <281975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281975#issuecomment-1906155244
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I connect and unlock my device prior to opening `trezor-suite`, **yes, the page shows a connected device**:
```
$ curl -s http://127.0.0.1:21325/status/ |  htmlq -- '.inner-container > p'
<p>Connected devices: 1</p>
```
If I open `trezor-suite`, and **then** connect and unlock my device, **no, the page does not show a connected device**:
```
$ curl -s http://127.0.0.1:21325/status/ |  htmlq -- '.inner-container > p'
<p>Connected devices: 0</p>
```
---

In both cases, no session is started, and `trezor-suite` sits at the "Connect a device" screen.
