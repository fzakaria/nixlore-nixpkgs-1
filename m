From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mokuro: 0.2.1 -> 0.2.2
Date: Thu, 13 Feb 2025 23:49:25 +0000
Message-ID: <380446.rc1955361332@nixpkgs.nixlore.dev>
In-Reply-To: <380446.rc1948119752@nixpkgs.nixlore.dev>
References: <380446@nixpkgs.nixlore.dev> <380446.rc1948119752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380446#discussion_r1955361332
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mokuro/package.nix b/pkgs/by-name/mo/mokuro/package.nix
> @@ -45,6 +43,7 @@ python3Packages.buildPythonApplication rec {
>    doCheck = false;
>  
>    meta = {
> +    changelog = "https://github.com/kha-white/mokuro/releases/tag/${src.tag}";

Here's another example:
If we weren't allowed to use `src.*` and we had a CHANGELOG.md file, we would have to write `____/blob/refs/tags/v${version}/CHANGELOG.md` if we wanted to be completely safe.
We could have just used `____/blob/${src.rev}/CHANGELOG.md` while setting only `tag = v"${version}"`.

---

I'll apply the suggestion, though, since I just want the PR to move along.
