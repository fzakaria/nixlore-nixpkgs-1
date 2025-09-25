From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Thu, 25 Sep 2025 11:08:33 +0000
Message-ID: <388939.rc2378716035@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc2373140320@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc2373140320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2378716035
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

> Should it be limited to create only 1 user? In postal the first created user don't inherit special permissions like we often see.

I was also wrong here too, all users created with the CLI are admin by default, I could add an option like `ensureAdminUsers = [{...}]`
