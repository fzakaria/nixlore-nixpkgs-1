From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oama: wrap binary with libsecret and gpg optionally
Date: Sun, 27 Apr 2025 19:33:36 +0000
Message-ID: <401420.rc2062705819@nixpkgs.nixlore.dev>
In-Reply-To: <401420.patch.8611acd9ba74@nixpkgs.nixlore.dev>
References: <401420@nixpkgs.nixlore.dev> <401420.patch.8611acd9ba74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401420#discussion_r2062705819
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oama/package.nix b/pkgs/by-name/oa/oama/package.nix
> @@ -3,17 +3,38 @@
> [...]
>      description = "OAuth credential MAnager";
>      homepage = "https://github.com/pdobsan/oama";
>      maintainers = with lib.maintainers; [ aidalgol ];
>  
>      passthru.updateScript = ./update.sh;
> +
> +    buildDepends = [
> +      makeWrapper

You could try `makeBinaryWrapper`, which creates a binary executable instead of a shell script wrapper.

```suggestion
      makeBinaryWrapper
```
