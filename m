From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add flake information to lib.trivial
Date: Sat, 20 Jan 2024 09:03:24 +0000
Message-ID: <278522.rc1460311887@nixpkgs.nixlore.dev>
In-Reply-To: <278522.rc1460289952@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev> <278522.rc1460289952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1460311887
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/flake-info.nix b/lib/flake-info.nix
> @@ -0,0 +1,34 @@
> [...]
> +  trivial = prevLib.trivial // {
> +    versionSuffix =
> +      ".${finalLib.substring 0 8 (self.lastModifiedDate or "19700101")}.${self.shortRev or "dirty"}";
> +    revisionWithDefault = default: self.rev or default;
> +
> +    # this overrides lib/trivial.nix, in which isFlake is unconditionally set
> +    # to false.
> +    isFlake = true;

Note that this may suffer from a similar expectation, but that expectation is less realistic to be executed, unless we give `lib` a special treatment in Nix's `call-flake.nix`. I don't like that idea.
