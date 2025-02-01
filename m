From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/user-groups: add a toggle for user account creation
Date: Sat, 01 Feb 2025 22:50:04 +0000
Message-ID: <358646.rc1938360061@nixpkgs.nixlore.dev>
In-Reply-To: <358646.rc1938353116@nixpkgs.nixlore.dev>
References: <358646@nixpkgs.nixlore.dev> <358646.rc1938353116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358646#discussion_r1938360061
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/user-enable-option.nix b/nixos/tests/user-enable-option.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  testScript = ''
> +    def check_user(username, status):
> +      check_fn = f"id {username}"
> +      if status == "success":
> +        machine.succeed(check_fn)
> +      elif status == "fail":
> +        machine.fail(check_fn)

I don't think this is a difficult abstraction, but I'm open to changing it. I'll implement the change shortly.
