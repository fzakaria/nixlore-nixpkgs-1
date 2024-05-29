From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stalwart-mail: do not use DynamicUser
Date: Wed, 29 May 2024 22:30:25 +0000
Message-ID: <315697.rc1619540523@nixpkgs.nixlore.dev>
In-Reply-To: <315697.patch.6ee84bcda0a8@nixpkgs.nixlore.dev>
References: <315697@nixpkgs.nixlore.dev> <315697.patch.6ee84bcda0a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315697#discussion_r1619540523
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
> @@ -48,6 +48,14 @@ in {
>        ];
>      };
>  
> +    users = {

Could we add a comment explaining why we are adding a user here. It doesnt need to be too long, hiw about something like
"This service stores a potentially large amount of data. Running it as a dynamic user would force chown to be run everytime the service is restarted on a potentially large number of files. That would cause unecessary and unwanted delays"
