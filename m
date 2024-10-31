From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: add patch to fix `$PATH` for nix-darwin
Date: Thu, 31 Oct 2024 17:22:42 +0000
Message-ID: <352666.rc1824873706@nixpkgs.nixlore.dev>
In-Reply-To: <352666.patch.c406d3b63011@nixpkgs.nixlore.dev>
References: <352666@nixpkgs.nixlore.dev> <352666.patch.c406d3b63011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352666#discussion_r1824873706
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -148,6 +148,20 @@ let
> [...]
>      };
>  
> +    patches = [
> +      # We don’t want to run `/usr/libexec/path_helper` on nix-darwin,
> +      # as it pulls in paths not tracked in the system configuration
> +      # and messes up the order of `$PATH`. Upstream are unfortunately
> +      # unwilling to accept a change for this and have recommended that
> +      # it should be a distro‐specific patch intesad.

```suggestion
      # it should be a distro‐specific patch instead.
```
