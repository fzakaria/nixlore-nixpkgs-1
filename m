From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/mythtv
Date: Sat, 12 Apr 2025 05:53:39 +0000
Message-ID: <382357.c2798509527@nixpkgs.nixlore.dev>
In-Reply-To: <382357@nixpkgs.nixlore.dev>
References: <382357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382357#issuecomment-2798509527
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For front-end only I tried the following:

```
  users.users.mythtv = {
    isNormalUser = true;
    group = "mythtv";
    extraGroups = [
      "audio"
      "video"
    ];
  };

  users.groups.mythtv = { };

  age.secrets.mythtv = {
    file = ../../secrets/mythtv.age;
    owner = "mythtv";
    group = "mythtv";
  };

  environment.etc."mythtv/config.xml" = {
    source = config.age.secrets.mythtv.path;
    mode = "0600";
    user = "mythtv";
    group = "mythtv";
  };

  services.cage = {
    enable = true;
    user = "mythtv";
    program = "${pkgs.mythtv}/bin/mythfrontend";
  };
```

Limitations:

* This is obviously not yet a module.
* mythfrontend really wants to find the config in `$HOME/.mythtv/config.xml`. The [docs](https://www.mythtv.org/wiki/Config.xml) say it should try `/etc/mythtv/config.xml` but this doesn't appear to be working. I tried creating a symlink, this worked, but mythtv replaced the symlink with the file. Setting `MYTHCONFDIR` might work. Maybe.
* Probably need to use a unix user specific to the frontend.

This appeared to work. As it it gets to the stage where it complains that the database schema is too old. Which is because my backend is using mythtv packages from https://www.deb-multimedia.org (this is a Debian system still), or version 33.1, but nixos has 34 in stable. There doesn't appear to be any easy way of getting version 34 installed on Debian (that I can see anyway).

I guess the next step would be to replace my server with nixos, but not quite ready to do that yet. Particularly as my installation depends on [legacy Perl code](https://github.com/ShephedProject/shepherd/tree/master) that may or may not be possible to get working under nixos.
