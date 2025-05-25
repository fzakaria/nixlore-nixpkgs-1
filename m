From: "LeCalicot" <LeCalicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxqt.pcmanfm-qt: Version mismatch or app is not called properly
Date: Sun, 25 May 2025 21:55:59 +0000
Message-ID: <410905.c2908109680@nixpkgs.nixlore.dev>
In-Reply-To: <410905@nixpkgs.nixlore.dev>
References: <410905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410905#issuecomment-2908109680
X-GitHub-Login: LeCalicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem came from somewhere else.

If someone encounter the same problem one day: pcmanfm-qt launches all subsequent windows in the same process, so if a pcmanfm-qt process is open, it just open a new window **from the same process** but not from the binary which has been called!

In Lubuntu, a pcmanfm-qt process is launched at startup, so when calling the Nix binary, it does not run the binary since the process already exists, and use the one from the system.
