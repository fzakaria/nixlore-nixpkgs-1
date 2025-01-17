From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network: make network setup service do not depend on udev, and fix typo with greTunnels
Date: Fri, 17 Jan 2025 07:34:20 +0000
Message-ID: <373931.c2597607919@nixpkgs.nixlore.dev>
In-Reply-To: <373931@nixpkgs.nixlore.dev>
References: <373931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373931#issuecomment-2597607919
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand what you're doing, but not why you're doing it. Using a device unit should not require adding a dependency on `systemd-udevd.service`: It's not mentioned in the manual nor done anywhere in nixpkgs. 

Maybe the actual issue may be the fact that network-setup.service is ordered after `systemd-udevd.service`? I don't see why it should...
