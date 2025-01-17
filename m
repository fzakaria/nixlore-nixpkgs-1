From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network: make network setup service do not depend on udev, and fix typo with greTunnels
Date: Fri, 17 Jan 2025 10:52:13 +0000
Message-ID: <373931.c2598037000@nixpkgs.nixlore.dev>
In-Reply-To: <373931@nixpkgs.nixlore.dev>
References: <373931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373931#issuecomment-2598037000
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also avoid linking the network-address-* to network-setup if we were to switch to `upholdBy` instead of `bindsTo`.
This would configure the interface whenever the device appear, not only once on boot, which is nice. The only problem is that it becomes impossible to manually stop these services, but maybe this is fine.
