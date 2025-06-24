From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Tue, 24 Jun 2025 08:35:41 +0000
Message-ID: <419487.rc2163309775@nixpkgs.nixlore.dev>
In-Reply-To: <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev> <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#discussion_r2163309775
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timekpr/package.nix b/pkgs/by-name/ti/timekpr/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +
> +      echo "Installing '$source_path' to '$target_file_path' with mode $target_mode"
> +
> +      install -Dm "$target_mode" "$source_path" "$target_file_path"
> +    done < debian/install
> +  '';
> +  meta = {
> +    description = "Timekpr-nExT, a fresh, simple and easy to use screen time managing application that helps optimizing time spent at computer for your subordinates, children or even for yourself.";

See the guidance in the `pkgs` README for writing a package description: https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes

In particular, iirc the noun should be omitted and the trailing punctuation:


```suggestion
    description = "A fresh, simple and easy to use screen time managing application that helps optimizing time spent at computer for your subordinates, children or even for yourself";
```

Additionally, it should be short and focus on the most relevant parts. I'd suggest removing unnecessary adjectives like "fresh, simple and easy" or maybe rephrasing the description?


Note you can also add a `longDescription` if the short description can't fully convey what you want. Or you wish to show usage examples, link to docs, etc.
