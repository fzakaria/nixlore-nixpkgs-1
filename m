From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nextcloud: Add test for object store
Date: Sat, 09 Mar 2024 16:08:12 +0000
Message-ID: <288323.c1986899777@nixpkgs.nixlore.dev>
In-Reply-To: <288323@nixpkgs.nixlore.dev>
References: <288323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288323#issuecomment-1986899777
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory it should work now but I get this error

```
fatal error: An error occurred (NoSuchBucket) when calling the ListObjectsV2 operation: The specified bucket does not exist
```

This is strange because in my own virtual machine setup (using nixos-shell), I can access the bucket and the files

```
{ pkgs, config, ... }: let

  accessKey = "nextcloud";
  secretKey = "test12345";

  adminuser = "root";
  adminpass = "test12345";

  rootCredentialsFile = pkgs.writeText "minio-credentials-full" ''
    MINIO_ROOT_USER=${accessKey}
    MINIO_ROOT_PASSWORD=${secretKey}
  '';

in {

      services.nextcloud = {
        enable = true;
        hostName = "localhost";
        package = pkgs.nextcloud28;
        database.createLocally = true;
        # Don't try this at home!
        config.adminpassFile = "${pkgs.writeText "adminpass" "test12345"}";
        config.objectstore.s3 = {
          enable = true;
          bucket = "nextcloud";
          autocreate = true;
          key = "nextcloud";
          secretFile = "${pkgs.writeText "secret" "test12345"}";
          hostname = "localhost";
          useSsl = false;
          port = 9000;
          usePathStyle = true;
          region = "us-east-1";
        };
      };

      services.minio = {
        enable = true;
        listenAddress = "0.0.0.0:9000";
        consoleAddress = "0.0.0.0:9001";
        inherit rootCredentialsFile;
      };

  environment.systemPackages = with pkgs; [
    minio-client awscli2
    (pkgs.writeScriptBin "nc-copy-shared-file" ''
      #!${pkgs.runtimeShell}
      export RCLONE_CONFIG_NEXTCLOUD_TYPE=webdav
      export RCLONE_CONFIG_NEXTCLOUD_URL="http://localhost/remote.php/dav/files/${adminuser}"
      export RCLONE_CONFIG_NEXTCLOUD_VENDOR="nextcloud"
      export RCLONE_CONFIG_NEXTCLOUD_USER="${adminuser}"
      export RCLONE_CONFIG_NEXTCLOUD_PASS="$(${pkgs.rclone}/bin/rclone obscure ${adminpass})"
      echo 'hello world' | ${pkgs.rclone}/bin/rclone rcat nextcloud:test-shared-file
    '')
    (pkgs.writeScriptBin "nc-diff-shared-file" ''
      #!${pkgs.runtimeShell}
      export AWS_ACCESS_KEY_ID=${accessKey}
      export AWS_SECRET_ACCESS_KEY=${secretKey}
      ${pkgs.awscli2}/bin/aws s3 ls s3://nextcloud --endpoint-url http://localhost:9000 --region us-east-1
    '')
  ];

}
```
