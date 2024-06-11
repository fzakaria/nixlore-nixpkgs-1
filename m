From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add objectstore test, refactor testing structure
Date: Tue, 11 Jun 2024 12:18:59 +0000
Message-ID: <319048.rc1634761797@nixpkgs.nixlore.dev>
In-Reply-To: <319048.patch.0b31ada92bde@nixpkgs.nixlore.dev>
References: <319048@nixpkgs.nixlore.dev> <319048.patch.0b31ada92bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319048#discussion_r1634761797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/with-objectstore.nix b/nixos/tests/nextcloud/with-objectstore.nix
> @@ -0,0 +1,94 @@
> [...]
> +      echo 'hello world' | ${pkgs.rclone}/bin/rclone rcat nextcloud:test-shared-file
> +    '';
> +
> +    diffSharedFile = pkgs.writeScript "diff-shared-file" ''
> +      #!${pkgs.runtimeShell}
> +      export AWS_ACCESS_KEY_ID=${accessKey}
> +      export AWS_SECRET_ACCESS_KEY=${secretKey}
> +      ${pkgs.awscli2}/bin/aws s3 cp s3://nextcloud /tmp/. --recursive --endpoint-url http://nextcloud:9000 --region us-east-1

```suggestion
      echo 'hello world' | ${lib.getExe pkgs.rclone} rcat nextcloud:test-shared-file
    '';

    diffSharedFile = pkgs.writeScript "diff-shared-file" ''
      #!${pkgs.runtimeShell}
      export AWS_ACCESS_KEY_ID=${accessKey}
      export AWS_SECRET_ACCESS_KEY=${secretKey}
      ${lib.getExe pkgs.awscli2} s3 cp s3://nextcloud /tmp/. --recursive --endpoint-url http://nextcloud:9000 --region us-east-1
```
