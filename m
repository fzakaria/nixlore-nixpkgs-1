From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libfprint-2-tod1-broadcom: init at 5.12.018
Date: Tue, 16 Jul 2024 09:24:55 +0000
Message-ID: <326272.c2230431488@nixpkgs.nixlore.dev>
In-Reply-To: <326272@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272#issuecomment-2230431488
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried rebuilding my system and it suddenly worked. I'm on unstable, so you might be right that it was the linked issue with `fprintd` and the merged changes have made it to unstable over night.

Anyways, I can confirm that the driver works as intended with the following config: :tada:
```
  services.fprintd = {
    enable = true;
    package = pkgs.fork.fprintd-tod;
    tod = {
      enable = true;
      driver = pkgs.fork.libfprint-2-tod1-broadcom;
    };
  };
```

With `fork` being set to this branch in my flake config like so:
```
nixpkgs-fork.url = "github:pitkling/nixpkgs/libfprint-2-tod1-broadcom";
```

Again, thank you very much for getting this to work! :bouquet:
