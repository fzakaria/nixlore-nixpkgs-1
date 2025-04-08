From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] centrifugo: 5.4.9 -> 6.1.0
Date: Tue, 08 Apr 2025 10:27:39 +0000
Message-ID: <396824.rc2032890272@nixpkgs.nixlore.dev>
In-Reply-To: <396824.patch.ffcc12d1924d@nixpkgs.nixlore.dev>
References: <396824@nixpkgs.nixlore.dev> <396824.patch.ffcc12d1924d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396824#discussion_r2032890272
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/centrifugo.nix b/nixos/modules/services/networking/centrifugo.nix
> @@ -65,6 +65,13 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = !(cfg.settings ? name) && !(cfg.settings ? port);

Perhaps add `lib.versionAtLeast cfg.package.version "6" -> …` condition since it’s technically possible to use this module with v5?
