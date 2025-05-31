From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation: add option to disable redirects
Date: Sat, 31 May 2025 21:02:21 +0000
Message-ID: <412731.rc2118249780@nixpkgs.nixlore.dev>
In-Reply-To: <412731.patch.e955658e1e9b@nixpkgs.nixlore.dev>
References: <412731@nixpkgs.nixlore.dev> <412731.patch.e955658e1e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412731#discussion_r2118249780
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
> @@ -8,6 +8,7 @@
>    baseOptionsJSON ? null,
>    warningsAreErrors ? true,
>    prefix ? ../../..,
> +  disableRedirects ? false,

Don't not uninvert boolean values, it's needlessly confusing and easy to get wrong.

```suggestion
  checkRedirects ? true,
```
