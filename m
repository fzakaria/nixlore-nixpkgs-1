From: "iffse" <iffse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pay-respects: add `runtimeRules` and `aiIntegration` options
Date: Thu, 21 Nov 2024 19:48:46 +0000
Message-ID: <357425.rc1852767374@nixpkgs.nixlore.dev>
In-Reply-To: <357425.patch.0b329e444e09@nixpkgs.nixlore.dev>
References: <357425@nixpkgs.nixlore.dev> <357425.patch.0b329e444e09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357425#discussion_r1852767374
X-GitHub-Login: iffse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/pay-respects.nix b/nixos/modules/programs/pay-respects.nix
> @@ -41,11 +47,49 @@ in
> [...]
> +        example = literalExpression ''
> +          [
> +            {
> +              command = "xl";
> +              match_err = [
> +                {
> +                  pattern = [
> +                    "libxl: error: .* Permission denied"

Are you tring to use regular expression here?

RegEx isn't used for general pattern matching, as the underlying regex library is regex_lite, which prioritize binary size and have worse performance. Matching only `permission denied` in pattern and match `libxl: error:` in suggest condition (`err_contains`) can achieve the same objective with probably less time complexity `~2n` vs `~n^2`
