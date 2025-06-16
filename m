From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: re-add patch to fix sandboxed builds using gyp on Darwin
Date: Mon, 16 Jun 2025 22:14:25 +0000
Message-ID: <416077.rc2150986859@nixpkgs.nixlore.dev>
In-Reply-To: <416077.patch.f0b3061fe882@nixpkgs.nixlore.dev>
References: <416077@nixpkgs.nixlore.dev> <416077.patch.f0b3061fe882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416077#discussion_r2150986859
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
> @@ -58,5 +58,15 @@ buildNodejs {
> [...]
>          revert = true;
>        })
> +      # Fixes builds with Nix sandbox on Darwin for gyp.
> +      # See https://github.com/NixOS/nixpkgs/issues/261820
> +      # and https://github.com/nodejs/gyp-next/pull/216
> +      (fetchpatch2 {
> +        name = "gyp-darwin-sandbox.patch";
> +        url = "https://github.com/nodejs/gyp-next/commit/706d04aba5bd18f311dc56f84720e99f64c73466.patch";

```suggestion
        url = "https://github.com/nodejs/gyp-next/commit/706d04aba5bd18f311dc56f84720e99f64c73466.patch?full_index=1";
```

Or use the old `fetchpatch`. #257446
