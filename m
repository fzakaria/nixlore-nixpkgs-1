From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batmon: init at 0.0.1
Date: Thu, 13 Jun 2024 22:22:45 +0000
Message-ID: <318868.rc1639007680@nixpkgs.nixlore.dev>
In-Reply-To: <318868.rc1638755036@nixpkgs.nixlore.dev>
References: <318868@nixpkgs.nixlore.dev> <318868.rc1638755036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318868#discussion_r1639007680
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/batmon/package.nix b/pkgs/by-name/ba/batmon/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +      An interactive viewer, similar to top, htop and other *top utilities,
> +      but about the batteries installed in your notebook.
> +    '';
> +    homepage = "https://github.com/6543/batmon/";
> +    changelog = "https://github.com/6543/batmon/releases/tag/v${version}";
> +    license = licenses.asl20;
> +    mainProgram = "batmon";
> +    platforms = platforms.linux;

I am not able to push to it, as the `Allow edits from maintainers` box seems to be unchecked. But I had a look upstream, and found out that `starship-battery` supports a whole range of systems.

```suggestion
    platforms = with platforms; unix ++ windows;
```
