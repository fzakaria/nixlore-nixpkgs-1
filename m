From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/juicefs: init
Date: Thu, 14 Nov 2024 10:52:31 +0000
Message-ID: <355879.c2476025850@nixpkgs.nixlore.dev>
In-Reply-To: <355879@nixpkgs.nixlore.dev>
References: <355879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355879#issuecomment-2476025850
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to use : 

```
services.redis.servers."default" = {
    enable = true;
    port = 6379;
    bind = "0.0.0.0";
    requirePass = "redis-password";
    settings = {
      appendonly = "yes";
      requirepass = "redis-password";
      user = "admin on >redis-password ~* +@all";
    };
  };

  services.juicefs = {
    enable = true;
    volumes.mys3 = {
      # Basic configuration
      name = "mys3vol";
      mountPoint = "/mnt/juicefs";
      metaUrl = "redis://admin:redis-password@localhost:6379/1";

      # MinIO/S3 configuration
      storage = "s3";
      bucket = "https://url:9000/juicefs";
      accessKey = builtins.getEnv "MINIO_ACCESS_KEY";
      secretKey = builtins.getEnv "MINIO_SECRET_KEY";

      # Cache settings
      cacheDir = "/var/cache/juicefs";
      cacheSize = "1G";
      compress = "lz4";
      writeback = true;
      extraArgs = [ "--cache-partial-only" ];
    };
  };
  
systemd.tmpfiles.rules = [
    "d /var/cache/juicefs 0755 root root -"
    "d /var/lib/redis 0700 redis redis -"
  ];

```
