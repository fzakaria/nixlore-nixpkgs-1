From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alist: mark as insecure
Date: Fri, 13 Jun 2025 03:29:45 +0000
Message-ID: <416318.rc2144138096@nixpkgs.nixlore.dev>
In-Reply-To: <416318.patch.5fa650c80148@nixpkgs.nixlore.dev>
References: <416318@nixpkgs.nixlore.dev> <416318.patch.5fa650c80148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416318#discussion_r2144138096
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alist/package.nix b/pkgs/by-name/al/alist/package.nix
> @@ -103,6 +103,15 @@ buildGoModule rec {
> [...]
> +    knownVulnerabilities = [
> +      ''
> +        Alist was recently acquired by Bugotech, a company previously accused of injecting
> +        malicious code into open-source projects it acquired. Moreover, the ownership
> +        of its API server (alist.nn.ci), which is responsible for account creation specifically
> +        for certain storage drivers such as 115open, remains unclear, posing a potential
> +        risk of account compromise or theft.
> +      ''

This is an unacceptable accusation on Bugotech. Okay, maybe not really an accusation *here* but I think it's neither relevant nor satisfactory.

If you have evidence of compromise, please state so *directly*. If you don't, state the *actual* reason, something like:

```suggestion
      "Alist was acquired by Bugotech, a company distrusted by the community"
      "Uses a questionable API server alist.nn.ci for account creation for certain drivers"
```
