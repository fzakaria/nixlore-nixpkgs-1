From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: devendor bundled git
Date: Sat, 09 Dec 2023 20:30:21 +0000
Message-ID: <273098.rc1421566974@nixpkgs.nixlore.dev>
In-Reply-To: <273098.rc1421508511@nixpkgs.nixlore.dev>
References: <273098@nixpkgs.nixlore.dev> <273098.rc1421508511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273098#discussion_r1421566974
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
> @@ -127,10 +130,23 @@ let
> [...]
> -      for file in $(find . -type f \( -name \*.node -o -name ${pname} -o -name \*.so\* \) ); do
> +      for file in $(find . -type f \( -name \*.node -o -name ${pname} -o -name git -o -name git-\* -o -name scalar -o -name \*.so\* \) ); do
>          patchelf --set-rpath ${libPath}:$out/share/${pname} $file || true
>        done
>        popd
> +
> +      pushd $out/share/${pname}/resources/app.asar.unpacked/git
> +      for dir in bin lib libexec share; do

This is the original Gitkraken `git` directory tree:
```
.
├── bin
├── libexec
├── share
└── ssl
```

This is the nixpkgs `git` directory tree:
```
/nix/store/zcpq1fivdd131gshg58m4cyq7fwqr3j8-git-2.42.0
├── bin
├── lib
├── libexec
└── share
```

As you can see, the `ssl` directory is not to be found in the nixpkgs `git` tree.

I first tried to just `rm -rf $out/share/${pname}/resources/app.asar.unpacked/git` then `ln` to the nixpkgs `git`, but then it was not possible to push to any repository from Gitkraken due to the following SSL error:
```
Push gitkraken-bundled-git: fatal: unable to access 'https://github.com/nicolas-goudry/nixpkgs.git/': error setting certificate file: /nix/store/l02yd3ssx9qyfljxf0m5yzyw7gyq1g88-gitkraken-9.10.0/share/gitkraken/resources/app.asar.unpacked/git/ssl/cacert.pem
```

I tried to find this request of the `cacert.pem` file in the code without success.

In the end, I just resorted to remove all the subdirectories of the original `git` directory to replace them with the ones from nixpkgs `git`, leaving the original `ssl` directory as-is. And it worked.
