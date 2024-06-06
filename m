From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undertime: init at 4.0.0
Date: Thu, 06 Jun 2024 19:10:19 +0000
Message-ID: <315148.rc1630088074@nixpkgs.nixlore.dev>
In-Reply-To: <315148.patch.b06dd0206a99@nixpkgs.nixlore.dev>
References: <315148@nixpkgs.nixlore.dev> <315148.patch.b06dd0206a99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315148#discussion_r1630088074
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undertime/package.nix b/pkgs/by-name/un/undertime/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "undertime";
> +  version = "4.0.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitLab {
> +    owner = "anarcat";
> +    repo = pname;

There is a preference to avoid overuse of `pname` (see #277994)

```suggestion
    repo = "undertime";
```
