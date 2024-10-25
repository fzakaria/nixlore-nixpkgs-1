From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: Fixups
Date: Fri, 25 Oct 2024 17:55:13 +0000
Message-ID: <350820.rc1817119096@nixpkgs.nixlore.dev>
In-Reply-To: <350820.patch.4b411e35cb56@nixpkgs.nixlore.dev>
References: <350820@nixpkgs.nixlore.dev> <350820.patch.4b411e35cb56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350820#discussion_r1817119096
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -233,12 +196,27 @@ let
> [...]
> +      changelog = "https://github.com/edo9300/edopro/releases";
> +      license = lib.licenses.agpl3Plus;
> +      mainProgram = "ygoprodll";
> +      # This is likely a very easy app to port if you're interested.
> +      # We just have no way to test on other platforms.
> +      platforms = [
> +        "x86_64-linux"
> +        "aarch64-linux"

```suggestion
        # Currently offline mode does not work, the problem is that the core is updated whenever it is needed.
        # So in our method we would have to update the client if it's statically linked as well. 
        # It is possible but we have decided against it for now.  In theory if we added more logic to the update script it could work. 
        "aarch64-linux"
```
