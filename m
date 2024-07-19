From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Fri, 19 Jul 2024 12:22:29 +0000
Message-ID: <325541.c2239023939@nixpkgs.nixlore.dev>
In-Reply-To: <325541@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#issuecomment-2239023939
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As all blockers were merged, this is now ready for review. Should I squash the commits into a mergable set now or later? I figure there is some stuff that needs to be added to this.

There is also a running demo instance, deployed from this branch: https://weblate.erictapen.name

```nix
{ config, lib, pkgs, ... }: {

  services.weblate = {
    enable = true;
    localDomain = "weblate.erictapen.name";
    djangoSecretKeyFile = "/var/lib/weblate/django-secret";
    smtp = {
      enable = true;
      host = "mail.erictapen.name";
      user = "weblate@erictapen.name";
      passwordFile = "/var/lib/weblate/smtp-password";
    };
  };

}
```

@wegank @fricklerhandwerk
