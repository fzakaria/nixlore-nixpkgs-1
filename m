From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Fri, 04 Oct 2024 17:10:22 +0000
Message-ID: <336261.rc1788024964@nixpkgs.nixlore.dev>
In-Reply-To: <336261.rc1787069261@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.rc1787069261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1788024964
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -15,6 +15,8 @@
>  /.github/workflows @NixOS/Security @Mic92 @zowoq
>  /.github/workflows/check-nix-format.yml @infinisil
>  /.github/workflows/nixpkgs-vet.yml @infinisil @philiptaron
> +/.github/workflows/codeowners.yml @infinisil
> +/.github/OWNERS @infinisil
>  /ci @infinisil @philiptaron @NixOS/Security

Yeah there's a bunch more things we could do here. In particular I'm very interested in implementing local declaration of code ownership, e.g. using

```nix
/* Owner: @infinisil */
null
```

This could then be extended to support specifying required approvals or more:

```nix
/*
  Owner: @infinisil
  NeedsToApprove: @cafkafk 
*/
null
```

Or we could even do something like: Request a review by the maintainer, but if they don't respond within a week, request a review by the maintainer of the parent directory, etc.

Of course this all needs to be implemented unless we can find a third-party project that did it already, but the possibilities are almost endless :)
