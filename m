From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] testers.lycheeLinkCheck: init
Date: Sun, 26 May 2024 14:37:07 +0000
Message-ID: <298665.rc1615216116@nixpkgs.nixlore.dev>
In-Reply-To: <298665.patch.984b45c60921@nixpkgs.nixlore.dev>
References: <298665@nixpkgs.nixlore.dev> <298665.patch.984b45c60921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298665#discussion_r1615216116
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/lychee.nix b/pkgs/build-support/testers/lychee.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +      # These can be overriden with overrideAttrs if needed.
> +      passthru = {
> +        inherit lychee remapUrl;
> +        config = {
> +          include_fragments = true;
> +        } // lib.optionalAttrs (finalAttrs.passthru.remapUrl != null) {
> +          remap = [ "${remapUrl} file://${finalAttrs.site}" ];

```suggestion
```
