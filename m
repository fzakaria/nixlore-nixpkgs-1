From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: add systemd user service and test
Date: Mon, 30 Oct 2023 07:27:04 +0000
Message-ID: <263188.rc1375766205@nixpkgs.nixlore.dev>
In-Reply-To: <263188.rc1375445384@nixpkgs.nixlore.dev>
References: <263188@nixpkgs.nixlore.dev> <263188.rc1375445384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263188#discussion_r1375766205
X-GitHub-Login: happysalada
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

- on the concept of who runs the system service, you can create a user "livebook" that will run the service, and set a group and the group access accordingly. So I don't think there is a problem of running as root.
- on the concept of authentication there are 3 providers used for authentication https://hexdocs.pm/livebook/authentication.html.

That said though, I agree with what you are saying as running a livebook as a single user and not caring about much (I think that will be the most common use case in nixos).
The fact that livebook doesn't have a granular system of permission makes a good argument for running this as a user service.
Maybe we should add a comment in the tune of 
"Since livebook doesn't have a granular permission system (a user either has access to all the data or none at all), the decision was made to run this as a user service, if that changes in the future, this can be changed to a system service".
