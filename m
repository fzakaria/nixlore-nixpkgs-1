From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.filedate: init at 3.0
Date: Thu, 09 May 2024 16:06:12 +0000
Message-ID: <309885.rc1595661852@nixpkgs.nixlore.dev>
In-Reply-To: <309885.patch.2ec7c081dfbc@nixpkgs.nixlore.dev>
References: <309885@nixpkgs.nixlore.dev> <309885.patch.2ec7c081dfbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309885#discussion_r1595661852
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filedate/default.nix b/pkgs/development/python-modules/filedate/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "filedate";
> +  version = "3.0";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "kubinka0505";
> +    repo = pname;

```suggestion
    repo = "filedate";
```
`repo` and `pname` are semantically different, so we should not use `repo = pname`.

see also https://github.com/NixOS/nixpkgs/issues/277994
