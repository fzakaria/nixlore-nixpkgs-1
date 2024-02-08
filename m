From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hermitcli: init at 0.28.2
Date: Thu, 08 Feb 2024 22:12:51 +0000
Message-ID: <287322.rc1483650194@nixpkgs.nixlore.dev>
In-Reply-To: <287322.patch.b877cf77e1f2@nixpkgs.nixlore.dev>
References: <287322@nixpkgs.nixlore.dev> <287322.patch.b877cf77e1f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287322#discussion_r1483650194
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hermitcli/package.nix b/pkgs/by-name/he/hermitcli/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  subPackages = [ "cmd/hermit" ];
> +
> +  meta = with lib; {
> +    homepage = "https://cashapp.github.io/hermit";
> +    description = "Hermit manages isolated, self-bootstrapping sets of tools in software projects.";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ cbrewster ];
> +    platforms = platforms.all;

```suggestion
    meta.mainProgram = "hermit";
    platforms = platforms.all;
```
This will help `nix run` work.
