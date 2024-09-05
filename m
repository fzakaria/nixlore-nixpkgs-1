From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Thu, 05 Sep 2024 17:47:31 +0000
Message-ID: <335751.rc1745941866@nixpkgs.nixlore.dev>
In-Reply-To: <335751.rc1742363590@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.rc1742363590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1745941866
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/hook.nix b/pkgs/by-name/ca/cargo-tauri/hook.nix
> @@ -0,0 +1,55 @@
> [...]
> +let
> +  kernelName = stdenv.hostPlatform.parsed.kernel.name;
> +in
> +makeSetupHook {
> +  name = "tauri-hook";
> +
> +  propagatedBuildInputs = [
> +    cargo

> Why does this hook need to propagate cargo?

I don't think it really does need to, but this appears to be an [internal implementation detail](https://github.com/NixOS/nixpkgs/blob/9c5c04ca4361effd7e0359dde6dae7c12822f243/pkgs/build-support/trivial-builders/default.nix#L592) of `makeSetupHook`
