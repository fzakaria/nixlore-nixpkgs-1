From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mailpit: implement `passthru.updateScript`
Date: Wed, 03 Jul 2024 12:13:10 +0000
Message-ID: <324302.rc1664091622@nixpkgs.nixlore.dev>
In-Reply-To: <324302.patch.7047c0331acc@nixpkgs.nixlore.dev>
References: <324302@nixpkgs.nixlore.dev> <324302.patch.7047c0331acc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324302#discussion_r1664091622
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailpit/default.nix b/pkgs/servers/mail/mailpit/default.nix
> @@ -1,24 +1,27 @@
> [...]
> +  version = versions.version;
>  
>    src = fetchFromGitHub {
>      owner = "axllent";
>      repo = "mailpit";
>      rev = "v${version}";
> -    hash = "sha256-5QEn4sEZgtoFrVonZsAtvzhEkxYGDEWwhJOxqwWQJTk=";
> +    hash = versions.hash;

```suggestion
    inherit (source) hash;
```
