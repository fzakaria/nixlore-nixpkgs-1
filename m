From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: package from source
Date: Sun, 15 Sep 2024 12:34:11 +0000
Message-ID: <340829.rc1760038405@nixpkgs.nixlore.dev>
In-Reply-To: <340829.rc1750816640@nixpkgs.nixlore.dev>
References: <340829@nixpkgs.nixlore.dev> <340829.rc1750816640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340829#discussion_r1760038405
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad-vpn/default.nix b/pkgs/applications/networking/mullvad-vpn/default.nix
> @@ -1,145 +1,81 @@
> [...]
> -    platforms = [ "x86_64-linux" "aarch64-linux" ];
> -    maintainers = with maintainers; [ Br1ght0ne ymarkus ataraxiasjel ];
> +    changelog = "https://github.com/mullvad/mullvadvpn-app/blob/${src.rev}/CHANGELOG.md";
> +    license = lib.licenses.gpl3Only;
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

A package should restrict platforms based on what the package itself could theoretically support if all of its dependencies worked as intended on the platform. If one of those dependencies did not work, eval would simply fail at that dependency.

I don't see any need to restrict platforms for this package. Simply leave it at the default which is `all`.

```suggestion
```

If the build is broken on i.e. Darwin but it should work in theory, you should set meta.broken accordingly, ideally with a hint as to why it doesn't work. Again though, if it's broken due to a broken dep, only that dep should be marked as broken and that will make the eval fail.
