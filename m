From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Wed, 24 Sep 2025 11:54:13 +0000
Message-ID: <388939.rc2375534201@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc2373140320@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc2373140320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2375534201
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.md b/nixos/modules/services/mail/postal.md
> @@ -0,0 +1,112 @@
> [...]
> +  };
> +
> +  # needed because we changed the certificate group owner
> +  users.users.nginx.extraGroups = [ "postal" ];
> +}
> +```
> +
> +Create the initial user using the cli:

I'm not sure if it worth it:
- When using SSO it's not mandatory to create a user this way,  but it could be facultative of course.
- The postal cli is very interactive, `make-user` will fail if the user already exist, so we would first need to test if he exists via `echo "User.find_by(...)"  | postal console`, and I got some strange failures with this on aarch64 (especially in the of borg pipeline, not on real hosts).
- Should it be limited to create only 1 user? In postal the first created user don't inherit special permissions like we often see.

If you think it's worth it I will gadly have a look at it :)
