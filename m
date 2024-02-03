From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Sat, 03 Feb 2024 19:06:36 +0000
Message-ID: <282022.c1925431210@nixpkgs.nixlore.dev>
In-Reply-To: <282022@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#issuecomment-1925431210
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only thing that gives me pause is the handling of `root=`, and how it relates to #285254. I think we might instead want something like
> 
> ```
> options.boot.initrd.rootFS = mkOption {
>   type = types.enum [ "fstab" "gpt-auto" ];
> };
> ```
> 
> so that it can be extended with the other options that systemd supports in the future, rather than having this `boot.initrd.gptAutoRoot.enable` option.

That makes sense. It would default to fstab, you think? Or to something else?
