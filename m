From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] direwolf: refactor; direwolf-unstable: init at 1.7-unstable-2025-04-29
Date: Mon, 12 May 2025 00:04:50 +0000
Message-ID: <406106.rc2083657626@nixpkgs.nixlore.dev>
In-Reply-To: <406106.rc2083512358@nixpkgs.nixlore.dev>
References: <406106@nixpkgs.nixlore.dev> <406106.rc2083512358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406106#discussion_r2083657626
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/direwolf-unstable/package.nix b/pkgs/by-name/di/direwolf-unstable/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +}:
> +
> +(direwolf.override {
> +  inherit hamlibSupport gpsdSupport extraScripts;
> +}).overrideAttrs
> +  (finalAttrs: {
> +    # Next version is 1.8
> +    version = "1.8-unstable-2025-04-29";

Both have very slow release cycles and have some significant features that I would like to use that aren't present in the latest stable version. This shouldn't require much maintenance, considering updates are going to be, for the most part, completely automated. If there is a policy or other concrete reason against including unstable variants of packages, then fair enough, but both are, in my opinion, value added.

I do get what you mean about it maybe being a better fit for NUR. In fact, I do have a custom direwolf derivation in my own nur-packages. I feel that that shouldn't preclude it from being in nixpkgs though. Nixpkgs has a higher standard for quality than NUR does, and I believe this meets that higher standard.
