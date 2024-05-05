From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: add "wpa2" to authentication.mode enum
Date: Sun, 05 May 2024 22:37:13 +0000
Message-ID: <309028.c2094976719@nixpkgs.nixlore.dev>
In-Reply-To: <309028@nixpkgs.nixlore.dev>
References: <309028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309028#issuecomment-2094976719
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I'm not sure whether it would be a good idea to add this new mode to the upstream module. If possible, users should choose the (arguably) more secure SHA256 based method, and avoid the SHA1 based variant. And I would generally like the upstream module to provide good defaults. Having wpa2 and wpa2-sha256 might cause some confusion if someone doesn't know exactly what the difference is.

You are right in that some older devices might require the use of WPA2 (which is unfortunate), but in that case you can still just select `wpa2-sha256` and override the mgmt algorithm with a single option:

```nix
wpa_key_mgmt = mkForce "WPA-PSK";
```
