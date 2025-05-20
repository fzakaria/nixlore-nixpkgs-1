From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davis: pin to php83 because php84 broke imap
Date: Tue, 20 May 2025 16:05:58 +0000
Message-ID: <405607.rc2098354073@nixpkgs.nixlore.dev>
In-Reply-To: <405607.patch.c1bbd4cb879b@nixpkgs.nixlore.dev>
References: <405607@nixpkgs.nixlore.dev> <405607.patch.c1bbd4cb879b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405607#discussion_r2098354073
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davis/package.nix b/pkgs/by-name/da/davis/package.nix
> @@ -27,8 +29,11 @@ php.buildComposerProject2 (finalAttrs: {
>      rm -rf "$out/share"
>    '';
>  
> -  passthru.tests = {
> -    inherit (nixosTests) davis;
> +  passthru= {
> +    php = php83;

```suggestion
    php = php83;
```
`php83` should be overridden in interface. (See my other comment.)
