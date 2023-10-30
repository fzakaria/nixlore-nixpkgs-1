From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: add systemd user service and test
Date: Mon, 30 Oct 2023 00:19:00 +0000
Message-ID: <263188.rc1375556998@nixpkgs.nixlore.dev>
In-Reply-To: <263188.rc1375445384@nixpkgs.nixlore.dev>
References: <263188@nixpkgs.nixlore.dev> <263188.rc1375445384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263188#discussion_r1375556998
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/livebook.nix b/nixos/modules/services/development/livebook.nix
> @@ -0,0 +1,75 @@
> [...]
> +        The address to start the web application on.  Must be a valid IPv4 or
> +        IPv6 address.
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enableUserService {
> +    systemd.user.services.livebook = {

Maybe I object to it being exclusively a system service.  I don't understand how some things would work.

How would security work?  Wouldn't that just give all users with access to the notebooks root access?

What happens when the server saves a notebook as a *.livemd file?  Would that be owned by root?  That sounds like it would be annoying for users.
