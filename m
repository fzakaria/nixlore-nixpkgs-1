From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coost: 3.0.0 -> 3.0.2, migrate to by-name
Date: Fri, 10 May 2024 04:49:29 +0000
Message-ID: <310221.rc1596250671@nixpkgs.nixlore.dev>
In-Reply-To: <310221.patch.1b448e33fe12@nixpkgs.nixlore.dev>
References: <310221@nixpkgs.nixlore.dev> <310221.patch.1b448e33fe12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310221#discussion_r1596250671
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coost/package.nix b/pkgs/by-name/co/coost/package.nix
> @@ -10,15 +10,15 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "idealvin";
> -    repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-qpJh1yl0lYYszNHGo5Jkbzal2hnVzg7UUxiyg/Grva8=";
> +    repo = finalAttrs.pname;
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-HbMenAL/UWsqQ1o7cMeWfwXkLh4GxIKV7iuZQD3hDA8=";

```suggestion
    hash = "sha256-HbMenAL/UWsqQ1o7cMeWfwXkLh4GxIKV7iuZQD3hDA8=";
```
