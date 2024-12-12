From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosModules.MooseFS: Improve
Date: Thu, 12 Dec 2024 10:53:58 +0000
Message-ID: <360140.c2538545170@nixpkgs.nixlore.dev>
In-Reply-To: <360140@nixpkgs.nixlore.dev>
References: <360140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360140#issuecomment-2538545170
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to use now : 

```
services.moosefs = {
    masterHost = "100.66.36.111";
    master = {
      enable = true;
      autoInit = true;  # Enable AutoInit
      openFirewall = true;
      exports = [
        "100.66.36.0/24 / rw,alldirs,admin,maproot=0:0"
      ];
    };
  };
```
or
```
services.moosefs = {
    masterHost = "100.66.36.111";
    master = {
      enable = true;
      # autoInit is false by default
      openFirewall = true;
      exports = [
        "100.66.36.0/24 / rw,alldirs,admin,maproot=0:0"
      ];
    };
  };
```

And you can run : `mfsmaster-init`
