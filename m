From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Wed, 27 Mar 2024 20:06:56 +0000
Message-ID: <296718.rc1541957437@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1540189810@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1540189810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1541957437
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
> @@ -0,0 +1,210 @@
> [...]
> +          logging = {
> +            min_level = "info";
> +            writers = singleton {
> +              type = "stdout";
> +              format = "pretty-colored";
> +              time_format = " ";
> +            };
> +          };

That looks great to me, it is similar to what I ended up with (except that I was too lazy to set `delete_keys.* = true`). I would also set `encrypted.require = true`. I have been using this and it looks good. It also has a very obvious failure mode
