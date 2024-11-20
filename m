From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rundeck: init at 5.8.0
Date: Wed, 20 Nov 2024 15:44:58 +0000
Message-ID: <357533.c2488933993@nixpkgs.nixlore.dev>
In-Reply-To: <357533@nixpkgs.nixlore.dev>
References: <357533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357533#issuecomment-2488933993
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to use : 

```
  services.rundeck = {
    enable = true;
    javaOpts = [ "-Xmx4g" ];
    properties = {
      "server.address" = "0.0.0.0";
      "server.port" = "4440";
      "grails.serverURL" = "http://localhost:4440";
    };

    # Optional 
    # SSL
    ssl = {
      enable = true;
      keyStore = "/etc/rundeck/ssl/keystore";
      keyStorePassword = "your_pwd";
      keyPassword = "your_pwd";
    };

    # Env
    environmentFile = "/etc/rundeck/rundeck.env";
  };
```
