From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add s3Bucket option
Date: Wed, 25 Oct 2023 13:50:01 +0000
Message-ID: <262806.rc1371799420@nixpkgs.nixlore.dev>
In-Reply-To: <262806.patch.c917559885f9@nixpkgs.nixlore.dev>
References: <262806@nixpkgs.nixlore.dev> <262806.patch.c917559885f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262806#discussion_r1371799420
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -929,32 +940,23 @@ in {
> [...]
> +            sum = l: lib.fold (x: y: x + y) 0 l;
> +          in
> +            sum (map (x: boolToInt (x != null)) [
> +              data.dnsProvider
> +              data.webroot
> +              data.listenHTTP
> +              data.s3Bucket
> +            ]) != 1;

I find the following much easier to read:

```suggestion
          assertion = lib.length (lib.filter (x: x != null) [
            data.dnsProvider
            data.webroot
            data.listenHTTP
            data.s3Bucket
          ]) != 1;
```
