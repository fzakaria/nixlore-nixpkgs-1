From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pay-respects: add `runtimeRules` and `aiIntegration` options
Date: Thu, 21 Nov 2024 20:28:40 +0000
Message-ID: <357425.rc1852837978@nixpkgs.nixlore.dev>
In-Reply-To: <357425.rc1852767374@nixpkgs.nixlore.dev>
References: <357425@nixpkgs.nixlore.dev> <357425.rc1852767374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357425#discussion_r1852837978
X-GitHub-Login: SigmaSquadron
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

Thanks, that was my bad. I'm now suggesting `permission denied` in the pattern and and using `err_contains` to restrict it to `libxl` errors.
