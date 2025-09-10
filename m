From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frida-tools: hanging on ios devices
Date: Wed, 10 Sep 2025 10:55:48 +0000
Message-ID: <405535.c3274422599@nixpkgs.nixlore.dev>
In-Reply-To: <405535@nixpkgs.nixlore.dev>
References: <405535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405535#issuecomment-3274422599
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the issue, it was having iwd as a WiFi backend for NetworkManager.

So this doesn't work

```nix
networking.networkmanager = {
  enable = true;
  wifi.backend = "iwd";
};
```

and this works

```nix
networking.networkmanager = {
  enable = true;
  # wifi.backend = "iwd";
};
```

NetworkManager is NOT required in general, I just have it in my config for "reasons". So yeah, fun.
