From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comet-gog: init at 0-unstable-2024-05-25
Date: Sat, 06 Jan 2024 07:18:08 +0000
Message-ID: <278800.rc1443650364@nixpkgs.nixlore.dev>
In-Reply-To: <278800.r1807287135@nixpkgs.nixlore.dev>
References: <278800@nixpkgs.nixlore.dev> <278800.r1807287135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278800#discussion_r1443650364
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comet/package.nix b/pkgs/by-name/co/comet/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "imLinguin";
> +    repo = "comet";
> +    rev = "17cc4a739de0f25e06fbaaca06047207b5048b94";
> +    hash = "sha256-QXNHTSsz93VM7u4yWtX5oKQb4ZpFgIqnj7rXyXohDEM=";
> +  };
> +
> +  nativeBuildInputs = [ python3.pkgs.pdm-backend ];

```suggestion
  nativeBuildInputs = with python3.pkgs; [ pdm-backend ];
```
This will make diffs easier to read when adding more deps.
