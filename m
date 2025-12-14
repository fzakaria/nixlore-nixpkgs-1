From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amule: fix and improve
Date: Sun, 14 Dec 2025 17:45:08 +0000
Message-ID: <403310.rc2617357689@nixpkgs.nixlore.dev>
In-Reply-To: <403310.rc2274903938@nixpkgs.nixlore.dev>
References: <403310@nixpkgs.nixlore.dev> <403310.rc2274903938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403310#discussion_r2617357689
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/amuled.nix b/nixos/modules/services/networking/amuled.nix
> @@ -1,89 +1,506 @@
> [...]
> +      Enabled = lib.mkOption {
> +        type = types.enum [
> +          0
> +          1
> +        ];
> +        default = 0;
> +        description = "Set to 1 to enable the web server";
> +      };

I thought about this and I don't know if I like it. Normally I would do something like what you propose for non freeform modules but here is different. It would mean that some options are booleans while the other ones are integers.

For example:
```nix
services.amule.settings = {
  WebServer.Enabled = true;
  ExternalConnect.ShowProgressBar = 1;
};
```

Unless we maintain list of the options which are actually booleans.
