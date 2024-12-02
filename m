From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writableDirWrapper: init
Date: Mon, 02 Dec 2024 22:58:10 +0000
Message-ID: <361114.rc1866739913@nixpkgs.nixlore.dev>
In-Reply-To: <361114.r2474102193@nixpkgs.nixlore.dev>
References: <361114@nixpkgs.nixlore.dev> <361114.r2474102193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361114#discussion_r1866739913
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writable-dir-wrapper/default.nix b/pkgs/build-support/writable-dir-wrapper/default.nix
> @@ -0,0 +1,190 @@
> [...]
> +    postLink = ''
> +      echo "Hello world!" | base64 > hello.txt
> +    '';
> +    exec = ''
> +      ./hello/bin/hello --greeting=$(<"hello.txt")
> +    '';
> +  }
> +  ```

I think this is a poor example, as it makes it appear this is a builder for creating the directory structured described (similar to `linkFarm` or `symlinkJoin`). Something like this would probably be better
```nix
{
  nativeBuildInputs = [
    (writableDirWrapper {
      name = "writable-hello";
      links = [
        {
          src = hello;
          dst = "hello";
        }
      ];
      postLink = ''
        echo "Hello world!" | base64 > hello.txt
      '';
      exec = ''
        ./hello/bin/hello --greeting=$(<"hello.txt")
      '';
    })
  ];
  
  postInstall = ''
    writable-hello
  '';
```
