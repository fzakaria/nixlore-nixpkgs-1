From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] voikko-fi: init at 2.5
Date: Thu, 06 Nov 2025 15:45:32 +0000
Message-ID: <420749.rc2499554705@nixpkgs.nixlore.dev>
In-Reply-To: <420749.patch.ad4549120b4a@nixpkgs.nixlore.dev>
References: <420749@nixpkgs.nixlore.dev> <420749.patch.ad4549120b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420749#discussion_r2499554705
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voikko-fi/package.nix b/pkgs/by-name/vo/voikko-fi/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  version = "2.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "voikko";
> +    repo = "corevoikko";
> +    tag = "rel-voikko-fi-${finalAttrs.version}";
> +    hash = "sha256-0MIQ54dCxyAfdgYWmmTVF+Yfa15K2sjJyP1JNxwHP2M=";
> +  };

Hot take (probably disagreeable with other maintainers): I'd be happy with `version = "0.0.0"` and `inherit (libvoikko) src`, and with 1 FOD instead of 2 FODs. I don't expect anyone to run `lib.version*` comparisons on this package, and I think it's reasonable to expect that `libvoikko` and `voikko-fi` taken from the same commit are compatible... `libvoikko` also seems to have more frequent releases than `voikko-fi` anyway. Also I wonder if rryantm is going to be able to distinguish between the voikko-fi tags and libvoikko tags.

But I'll leave that decision to you
