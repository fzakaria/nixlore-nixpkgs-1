From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: add "wpa2" to authentication.mode enum
Date: Mon, 06 May 2024 00:26:11 +0000
Message-ID: <309028.c2095017574@nixpkgs.nixlore.dev>
In-Reply-To: <309028@nixpkgs.nixlore.dev>
References: <309028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309028#issuecomment-2095017574
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If possible, users should choose the (arguably) more secure SHA256 based method, and avoid the SHA1 based variant. And I would generally like the upstream module to provide good defaults.

This PR doesn't change the default. It just adds a new value to the enum. I think the default should be kept as `wpa3-sae`.

"WPA-PSK" uses HMAC-SHA1 (as opposed to "WPA-PSK-SHA256", which uses HMAC-SHA256).

Per https://crypto.stackexchange.com/questions/26510/why-is-hmac-sha1-still-considered-secure , the weaknesses of SHA1 don't impact the security of HMAC-SHA1. This is likely why HMAC-SHA1 ("WPA-PSK") is still enabled by default in openwrt: https://github.com/openwrt/openwrt/blob/3f28c422ba7ca06efd41686fd2f9e664f7e8a12e/package/network/config/wifi-scripts/files/lib/netifd/hostapd.sh#L66C3-L67

Supporting such devices (which aren't necessarily old, my printer is a 2021 model) is an important part of making hostapd work well for users out-the-box.

That said, it sounds like WPA-PSK-SHA256 is preferable, so we should be encouraging users to use that.

How about I rename "wpa2" to "wpa2-sha1", and document it as being less preferred than "wpa2-sha256"?

Separately, we could consider changing `authentication.mode` to be a list of strings, rather than a string, to support multiple algorithms, as hostapd supports, and as openwrt configures.
