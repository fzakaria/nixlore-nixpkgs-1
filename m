From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: CA fixes
Date: Tue, 17 Oct 2023 08:30:21 +0000
Message-ID: <261571.rc1361728625@nixpkgs.nixlore.dev>
In-Reply-To: <261571.patch.39243b2a16a1@nixpkgs.nixlore.dev>
References: <261571@nixpkgs.nixlore.dev> <261571.patch.39243b2a16a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261571#discussion_r1361728625
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -996,7 +996,7 @@ rec {
>      if isStringLike x then
>        let str = toString x; in
>        substring 0 1 str == "/"
> -      && dirOf str == storeDir
> +      && (dirOf str == storeDir || builtins.match "^/[A-Za-z0-9]{52}" str != null)

It must not be 53 characters or more for CA.

```suggestion
      && (dirOf str == storeDir || builtins.match "^/[A-Za-z0-9]{52}($|/)" str != null)
```
