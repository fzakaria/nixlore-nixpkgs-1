From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: avoid rebuilding the initrd every time the etc contents change
Date: Wed, 09 Oct 2024 22:31:30 +0000
Message-ID: <340722.rc1794315240@nixpkgs.nixlore.dev>
In-Reply-To: <340722.rc1749970642@nixpkgs.nixlore.dev>
References: <340722@nixpkgs.nixlore.dev> <340722.rc1749970642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340722#discussion_r1794315240
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/activation/etc-overlay-immutable.nix b/nixos/tests/activation/etc-overlay-immutable.nix
> @@ -23,6 +23,15 @@
>      specialisation.new-generation.configuration = {
>        environment.etc."newgen".text = "newgen";
>      };
> +
> +    assertions = lib.mkIf (lib.length (lib.attrNames config.specialisation) > 0) [

Can't we just check this during runtime of the test? I.e. compare their sha256sum?

I think that would be a little cleaner.
