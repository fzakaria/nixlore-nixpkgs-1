From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soplex: init at 7.1.0
Date: Mon, 10 Jun 2024 23:28:52 +0000
Message-ID: <273296.rc1633958195@nixpkgs.nixlore.dev>
In-Reply-To: <273296.patch.f701112c6bab@nixpkgs.nixlore.dev>
References: <273296@nixpkgs.nixlore.dev> <273296.patch.f701112c6bab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273296#discussion_r1633958195
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soplex/package.nix b/pkgs/by-name/so/soplex/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Sequential object-oriented simPlex";
> +    homepage = "https://scipopt.org";
> +    license = with licenses; [ asl20 ];
> +    maintainers = with maintainers; [ david-r-cox ];
> +    mainProgram = "soplex";
> +  };

```suggestion
  meta = {
    homepage = "https://scipopt.org";
    description = "Sequential object-oriented simPlex";
    license = with lib.licenses; [ asl20 ];
    mainProgram = "soplex";
    maintainers = with lib.maintainers; [ david-r-cox ];
    platforms = lib.platforms.unix;
  };
```
