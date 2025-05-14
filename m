From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Wed, 14 May 2025 14:35:36 +0000
Message-ID: <406531.rc2089105943@nixpkgs.nixlore.dev>
In-Reply-To: <406531.rc2087723419@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.rc2087723419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2089105943
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/lib/data.nix b/pkgs/development/cuda-modules/lib/data.nix
> @@ -0,0 +1,690 @@
> [...]
> +    ```
> +  */
> +  redistSystems = [
> +    "linux-aarch64"
> +    "linux-all" # Taken to mean all other linux systems
> +    "linux-sbsa"
> +    "linux-x86_64"
> +    "source" # Source-agnostic platform

> I personally would put derived data in a derived.nix file.

Yes, I considered, I like this: we could have entry point at `data.nix` (`data/default.nix`), and then separately `schema.nix` and `derived.nix`. The real reason I posted the comment is I'm afraid I'll end up changing the indents in this file and screwing up the git-blame yet again. I reeeeeally want to get to a place where I can start relying on git-blame again but we keep doing global changes
