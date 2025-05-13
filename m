From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Tue, 13 May 2025 22:32:39 +0000
Message-ID: <406531.rc2087723419@nixpkgs.nixlore.dev>
In-Reply-To: <406531.r2838193108@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.r2838193108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2087723419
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

Parts like this (or, say, `redistNames`) can be derived from JSON, unlike e.g. the compatibility tables or the gencode lists. If we merge the db PR after cudaLib, I'd like to keep this file in place and include into the "db" without modification (except for removing the derivable bits maybe). Is there a name we could give this, other than `data.nix`, suggestive of it being the "human-maintained knowledge" as opposed to the derived/code-generated stuff?
