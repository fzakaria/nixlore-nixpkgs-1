From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-autoshare: init at 1.0.0b6
Date: Sun, 07 Jul 2024 21:35:57 +0000
Message-ID: <310093.rc1667769102@nixpkgs.nixlore.dev>
In-Reply-To: <310093.patch.2ac5ea7729f4@nixpkgs.nixlore.dev>
References: <310093@nixpkgs.nixlore.dev> <310093.patch.2ac5ea7729f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310093#discussion_r1667769102
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-autoshare/package.nix b/pkgs/by-name/gi/git-autoshare/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  # Tests require network
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/acsone/git-autoshare/releases/tag/${version}";
> +    description = "A git clone wrapper that automatically uses --reference to save disk space and download time.";
> +    homepage = "https://github.com/acsone/git-autoshare";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Only;
```
this license is [deprecated](https://github.com/NixOS/nixpkgs/blob/dc13fa9f319bae97dcfdf6a894bb324c0cfb594d/lib/licenses.nix#L1335). i couldn't find anywhere it's stated explicitly, but i don't see the "and later" clause ever used either, so this is probably correct
