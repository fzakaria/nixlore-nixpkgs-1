From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/user-groups: add a toggle for user account creation
Date: Sat, 01 Feb 2025 21:58:59 +0000
Message-ID: <358646.rc1938353116@nixpkgs.nixlore.dev>
In-Reply-To: <358646.patch.d36a3641485a@nixpkgs.nixlore.dev>
References: <358646@nixpkgs.nixlore.dev> <358646.patch.d36a3641485a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358646#discussion_r1938353116
X-GitHub-Login: nikstur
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

nit: this doesn't reduce duplication at all. You could also just write `machine.succeed`or `machine.fail`. This would also make the test easier to read because the reader doesn't first need to understand your abstraction.
