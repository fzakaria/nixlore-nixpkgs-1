From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions.systemd-manager: package manually
Date: Sat, 29 Jun 2024 13:31:19 +0000
Message-ID: <321469.c2198193658@nixpkgs.nixlore.dev>
In-Reply-To: <321469@nixpkgs.nixlore.dev>
References: <321469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321469#issuecomment-2198193658
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can I override this package? I thought this makes manually packaged extensions not overridable.

https://github.com/NixOS/nixpkgs/blob/153864b4ef7cfaa89ec5386028aa3ac51089f07d/pkgs/desktops/gnome/extensions/default.nix#L75

Changing this to 

```nix
    (extensions: extensions // (import ./manuallyPackaged.nix { inherit callPackage; }))
```

works.
