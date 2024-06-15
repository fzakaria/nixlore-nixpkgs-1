From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] treewide: replace name with pname
Date: Sat, 15 Jun 2024 07:44:05 +0000
Message-ID: <315183.rc1640863418@nixpkgs.nixlore.dev>
In-Reply-To: <315183.patch.f9cd82dcfd45@nixpkgs.nixlore.dev>
References: <315183@nixpkgs.nixlore.dev> <315183.patch.f9cd82dcfd45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315183#discussion_r1640863418
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lssecret/default.nix b/pkgs/misc/lssecret/default.nix
> @@ -6,12 +6,12 @@
> [...]
> -  name = "lssecret";
> +  pname = "lssecret";
>    version = "unstable-2022-12-02";
>  
>    src = fetchFromGitLab {
>      owner = "GrantMoyer";
> -    repo = name;
> +    repo = pname;

I would not do that. I would replace `fetchFromGitLab.pname` with a literal. 
```suggestion
    repo = "lssecret";
```
