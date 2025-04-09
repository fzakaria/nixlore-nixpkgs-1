From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/misc/nixpkgs add setting nixpkgs.config.allowUnfreePackages = ["list" "of" "packages"]
Date: Wed, 09 Apr 2025 17:03:06 +0000
Message-ID: <396595.c2790403621@nixpkgs.nixlore.dev>
In-Reply-To: <396595@nixpkgs.nixlore.dev>
References: <396595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396595#issuecomment-2790403621
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> Failed assertions:
>        - Your system configures nixpkgs with an externally created instance.
>        `nixpkgs.config` options should be passed when creating the instance instead.
> ```

There's 2 ways to use Nixpkgs: standalone, where NixOS configures Nixpkgs, or you can use NixOS with an already configured Nixpkgs. Yours seems to be of the latter kind, based on the error message. You could either change it to ignore the `pkgs` you already have, or you could change the config where that `pkgs` is constructed.
To say anything with more certainty, I'd have to know more about how you NixOS config is created.
