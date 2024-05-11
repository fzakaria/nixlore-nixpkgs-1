From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: sync with botocore
Date: Sat, 11 May 2024 11:05:03 +0000
Message-ID: <310068.rc1597426529@nixpkgs.nixlore.dev>
In-Reply-To: <310068.patch.07566095180d@nixpkgs.nixlore.dev>
References: <310068@nixpkgs.nixlore.dev> <310068.patch.07566095180d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310068#discussion_r1597426529
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli/default.nix b/pkgs/tools/admin/awscli/default.nix
> @@ -8,82 +8,89 @@
> [...]
>  
> -python3.pkgs.buildPythonApplication rec {
> -  pname = "awscli";
> -  version = "1.32.101"; # N.B: if you change this, change botocore and boto3 to a matching version too
> -  pyproject = true;
> +let
> +  botocoreVersion = python3.pkgs.botocore.version;
> +  versionMinor = toString (lib.toInt (lib.versions.minor botocoreVersion) - 2);

```suggestion
  # awscli.version should be pinned to 2 minor versions less than the botocoreVersion
  versionMinor = toString (lib.toInt (lib.versions.minor botocoreVersion) - 2);
```
