From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcsmanager: init at 10.7.1; mcsmanager-zip-tools: init at 1.0; mcsmanager-pty: init at 1.5.1
Date: Tue, 05 Aug 2025 14:28:01 +0000
Message-ID: <421595.rc2254535293@nixpkgs.nixlore.dev>
In-Reply-To: <421595.rc2254142603@nixpkgs.nixlore.dev>
References: <421595@nixpkgs.nixlore.dev> <421595.rc2254142603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421595#discussion_r2254535293
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcsmanager/package.nix b/pkgs/by-name/mc/mcsmanager/package.nix
> @@ -0,0 +1,194 @@
> [...]
> +    installPhase = ''
> +      runHook preInstall
> +
> +      cp -r . $out
> +
> +      runHook postInstall
> +    '';
> +  });

Thank you for your helpful feedback! There’s just one point I’d appreciate a bit more clarification on. Would you mind elaborating a bit on what you meant by “accidentally trigger rebuild”?

From my perspective, since the main package’s dependencies on the various components are essential, a rebuild in this case seems expected. Also, parsing paths into the envs hasn’t caused any noticeable issues in practice

If we were to modify this part, `finalAttrs` would lose much of its usefulness — we might lose the flexibility to adjust specific attributes via `overrideAttrs`, since everything is inside the `let in` block. We’d also lose some convenient access patterns (for example, `mcsmanager.daemon` would no longer be available, as it wouldn’t be exposed in the final derivation). On top of that, the update script would need a rewrite, which I’d prefer to avoid given that, as I understand it, the current approach provides much more benefit than the potential downsides.

Could you share a bit more about your concern here?
