From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.debug.throwTestFailures`: init
Date: Mon, 16 Jun 2025 17:29:06 +0000
Message-ID: <416207.rc2150507007@nixpkgs.nixlore.dev>
In-Reply-To: <416207.rc2145942389@nixpkgs.nixlore.dev>
References: <416207@nixpkgs.nixlore.dev> <416207.rc2145942389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416207#discussion_r2150507007
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/debug.nix b/lib/debug.nix
> @@ -454,6 +456,114 @@ rec {
> [...]
> +      description ? "tests",
> +      ...
> +    }:
> +    if failures == [ ] then
> +      null
> +    else
> +      let
> +        toPretty = generators.toPretty { allowPrettyValues = true; };

Great idea! I added the `unsafeDiscardStringContext` but just opted to put the values on their own lines to simplify making the indent line up:

```
trace: FAIL "bar":
Expected:
null

Result:
{
  a = 2;
}
```
