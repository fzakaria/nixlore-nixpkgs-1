From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] geo-activity-playground: init and init several deps for it
Date: Thu, 30 May 2024 20:07:51 +0000
Message-ID: <277386.rc1621371933@nixpkgs.nixlore.dev>
In-Reply-To: <277386.patch.5b66b8ac9026@nixpkgs.nixlore.dev>
References: <277386@nixpkgs.nixlore.dev> <277386.patch.5b66b8ac9026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277386#discussion_r1621371933
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geo-activity-playground/package.nix b/pkgs/by-name/ge/geo-activity-playground/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  nativeBuildInputs = [ python3.pkgs.pythonRelaxDepsHook ];
> +  pythonRelaxDeps = [
> +    "Pillow"
> +    "flask"
> +    "pyarrow"
> +  ];
> +  propagatedBuildInputs = with python3.pkgs; [
> +    poetry-core

```suggestion
  build-system = with python3.pkgs; [ poetry-core ];
  propagatedBuildInputs = with python3.pkgs; [
```
