From: "bretek" <bretek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rzls: init at 9.0.0-preview.25052.3
Date: Thu, 16 Jan 2025 21:39:22 +0000
Message-ID: <371569.rc1919249992@nixpkgs.nixlore.dev>
In-Reply-To: <371569.rc1913728664@nixpkgs.nixlore.dev>
References: <371569@nixpkgs.nixlore.dev> <371569.rc1913728664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371569#discussion_r1919249992
X-GitHub-Login: bretek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rz/rzls/package.nix b/pkgs/by-name/rz/rzls/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  pname = "rzls";
> +  dotnet-sdk =
> +    with dotnetCorePackages;
> +    sdk_9_0
> +    // {
> +      inherit
> +        (combinePackages [
> +          sdk_9_0

Ah! It makes sense now. Looks like it has cut about 1GB off the build closure if this command is correct
```nix-store --include-outputs -qR $(nix-instantiate '.' -A rzls) | xargs du -sb | awk '{ sum += $1 } END{ print sum }' | numfmt --to=si```
