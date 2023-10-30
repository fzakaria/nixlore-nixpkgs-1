From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: add systemd user service and test
Date: Mon, 30 Oct 2023 00:29:58 +0000
Message-ID: <263188.rc1375559506@nixpkgs.nixlore.dev>
In-Reply-To: <263188.rc1375445384@nixpkgs.nixlore.dev>
References: <263188@nixpkgs.nixlore.dev> <263188.rc1375445384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263188#discussion_r1375559506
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

A more livebook specific question: it's possible to connect a notebook to a running node.  You might want to do this if you want to use livebook to control the apps running on that node of if you want to access data on that node.  I think `epmd` will just enable this to work even if livebook and the node have different users, but I think this then gives all the users with access to livebook full access as the user running the attached node.

I guess what I'm saying with all these questions is that there are two ways to run livebook:

A. Each user runs livebook as their own tool and they don't care about security at all because they're the only one with access.
B. Somebody runs livebook for multiple users.  They care about security, so they lock down the systemd service as much as possible.  They probably also then force livebook to only use S3 as storage or something else that's shared.

I think A basically has to be a user service and B has to be a system service.  I'm personally only interested in use-case A.
