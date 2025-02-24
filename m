From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iosched: init module
Date: Mon, 24 Feb 2025 18:37:19 +0000
Message-ID: <318600.c2679334497@nixpkgs.nixlore.dev>
In-Reply-To: <318600@nixpkgs.nixlore.dev>
References: <318600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318600#issuecomment-2679334497
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is something I think NixOS needs.
> 
> The diff LGTM and is very high quality I might add.

Thank you!

> Could you go into detail what testing you have done on this? A NixOS test would also be amazing but not required.

I have been using this module as part of my Nix files with the following configuration since mid of last year without any issues:

```
hardware.block = {
  defaultScheduler = "kyber";
  defaultSchedulerRotational = "bfq";
  scheduler = {
    "mmcblk*" = "bfq";
  };
};
```

Testing this in a virtualised environment could be tricky, but I’ll think of something.

I suppose that providing a basic configuration and verifying that the generated udev rules are correct would be a good start, but it might be nice to check if the settings are actually applied to block devices.
