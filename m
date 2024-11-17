From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minutor: init at 2.21.0
Date: Sun, 17 Nov 2024 12:19:50 +0000
Message-ID: <356699.rc1845441205@nixpkgs.nixlore.dev>
In-Reply-To: <356699.patch.be835b400897@nixpkgs.nixlore.dev>
References: <356699@nixpkgs.nixlore.dev> <356699.patch.be835b400897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356699#discussion_r1845441205
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minutor/package.nix b/pkgs/by-name/mi/minutor/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "minutor";
> +  version = "2.21.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "mrkite";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "minutor";
```

Excessive reference to finalAttrs will increase the eval time, the pattern here is longer, and the reference here has no logical correspondence (in contrast with `version`)
