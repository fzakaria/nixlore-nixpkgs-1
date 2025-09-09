From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdpls: init at unstable-2025-08-06
Date: Tue, 09 Sep 2025 06:05:18 +0000
Message-ID: <374108.rc2332114098@nixpkgs.nixlore.dev>
In-Reply-To: <374108.patch.54ca818f5870@nixpkgs.nixlore.dev>
References: <374108@nixpkgs.nixlore.dev> <374108.patch.54ca818f5870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374108#discussion_r2332114098
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdpls/package.nix b/pkgs/by-name/md/mdpls/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  meta = {
> +    description = "Markdown preview language server";
> +    homepage = "https://github.com/euclio/mdpls";
> +    license = with lib.licenses; [
> +      mit # or
> +      asl20
> +    ];
> +    platforms = lib.platforms.linux;

https://github.com/euclio/mdpls/blob/329a63d045497a7af3371eefd828424a67ca5d61/.github/workflows/ci.yaml#L9-L10

In addition to Linux, upstream also supports macOS and Windows.
As the upstream project supports these platforms, would it be better to add other platforms to the list with `broken = true`?

```suggestion
    platforms = lib.platforms.unix ++ lib.platforms.windows;
    broken = !stdenv.hostPlatform.isLinux;
```
