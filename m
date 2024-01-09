From: "outfoxxed" <outfoxxed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acpid: refactor and add initrd support
Date: Tue, 09 Jan 2024 22:01:09 +0000
Message-ID: <277898.rc1446665043@nixpkgs.nixlore.dev>
In-Reply-To: <277898.rc1446647753@nixpkgs.nixlore.dev>
References: <277898@nixpkgs.nixlore.dev> <277898.rc1446647753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277898#discussion_r1446665043
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/acpid.nix b/nixos/modules/services/hardware/acpid.nix
> @@ -3,153 +3,189 @@
> [...]
>    };
> +in {
> +  options = {
> +    services.acpid = options true;
> +    boot.initrd.services.acpid = options false;
> +  };
> +
> +  config = mkMerge [

I've never experienced this issue and `mkMerge` assists readability a lot. Would you mind linking relevant issues so I can try to reproduce it or work around it?
