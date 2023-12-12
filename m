From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.emoji: 2.8.0 -> 2.9.0
Date: Tue, 12 Dec 2023 15:46:56 +0000
Message-ID: <273772.rc1424207308@nixpkgs.nixlore.dev>
In-Reply-To: <273772.patch.61cbcf9b0c51@nixpkgs.nixlore.dev>
References: <273772@nixpkgs.nixlore.dev> <273772.patch.61cbcf9b0c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273772#discussion_r1424207308
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emoji/default.nix b/pkgs/development/python-modules/emoji/default.nix
> @@ -16,7 +16,7 @@ buildPythonPackage rec {
>      owner = "carpedm20";
>      repo = pname;
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-fnVY4KwiqvSVYijlDckLq6qDrBJj/rJGMwaQ1mMygek=";
> +    hash = "sha256-unPd0Z9hKN1mNsHleytYaKsnnMhpUn5K0ByH8vHc0AU=";
>    };

Presumably, @r-ryantm didn't autogenerate the update PR due to the lack of `updateScript`?
This should be enough (along with adding `gitUpdater` to the inputs at the top of the file):
```suggestion
  };
  passthru.updateScript = gitUpdater {
    rev-prefix = "v";
  };
```
