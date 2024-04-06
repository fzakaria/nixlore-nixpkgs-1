From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smtp4dev: init at 3.3.4
Date: Sat, 06 Apr 2024 12:12:54 +0000
Message-ID: <301010.rc1554577717@nixpkgs.nixlore.dev>
In-Reply-To: <301010.rc1554479651@nixpkgs.nixlore.dev>
References: <301010@nixpkgs.nixlore.dev> <301010.rc1554479651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301010#discussion_r1554577717
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  projectFile = [ "smtp4dev.sln" ];
> +  nugetDeps = ./deps.nix;
> +
> +  executables = [ "Rnwood.Smtp4dev" ];
> +
> +  patchPhase = ''
> +    substituteInPlace Rnwood.Smtp4dev/Rnwood.Smtp4dev.csproj  --replace '$(SkipClientApp)' 'true'

For me `patchelf` seemed to be needed, otherwise I ran into an issue with OpenSSL not being found at runtime, which caused the UI to crash. But, that might be an issue with using a self-contained build, which might not be necessary in the first place. I'm not sure why I found that it was, I can investigate further.

Anyway: I can understand the draw of keeping the concerns separate but I have reasons to prefer it merged:

1. I've got it very close to the actual upstream build process; the only script required is the patchelf one. This is good because it is less fragile to updates. Everything can use standard language-specific hooks.
2. The specialized builders are probably not the ideal pattern anyway, aside from not supporting multi-language projects well, they also are awkward for supporting patterns like the new `finalAttrs:` pattern.
3. When doing it separately, it becomes a lot harder to use `overrideAttrs`, since there's a separate derivation that isn't easily accessible or overrideable. When doing it merged, the separate derivations are attributes that can be overridden.

So I think it is most idiomatic for it to just be one derivation.
