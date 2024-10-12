From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pr-tracker: init module
Date: Sat, 12 Oct 2024 15:08:03 +0000
Message-ID: <334482.rc1797716586@nixpkgs.nixlore.dev>
In-Reply-To: <334482.rc1795814860@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev> <334482.rc1795814860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482#discussion_r1797716586
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pr-tracker.nix b/nixos/modules/services/web-apps/pr-tracker.nix
> @@ -0,0 +1,315 @@
> [...]
> +      type = types.str;
> +      example = "https://github.com/me/my-pr-tracker-fork";
> +
> +      default = "https://git.qyliss.net/pr-tracker";
> +      description = ''
> +        The URL where users can download the program's source code.
> +      '';
> +    };

It also wouldn't tell you which specific version of the code the nistance was running.

If you do end up with optional nginx integration though, you could automate compliance through that, by having it automatically serve a source tarball and set that URL here. That way it would always reflect the actual source code being used, even if changes were made.  Here's an [example](https://git.qyliss.net/nixlib/tree/modules/server/mail/public-inbox/default.nix?id=3a58f35ee8ee6da08014cded4ee53dd8349e33b4#n6) of making such a tarball.
