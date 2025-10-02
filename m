From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ESPHome module: Failure to compile firmware because of DynamicUsers
Date: Thu, 02 Oct 2025 15:50:01 +0000
Message-ID: <339557.c3361954390@nixpkgs.nixlore.dev>
In-Reply-To: <339557@nixpkgs.nixlore.dev>
References: <339557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339557#issuecomment-3361954390
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to workaround this with:

````
  services.esphome = {
    enable = true;
    package = unstable.esphome;
  };
  systemd.services.esphome.serviceConfig = {
    ProtectSystem = lib.mkForce "off";
    DynamicUser = lib.mkForce "false";
    User = "esphome";
    Group = "esphome";
  };
  users.users.esphome = {
    isSystemUser = true;
    home = "/var/lib/esphome";
    group = "esphome";
  };
  users.groups.esphome = {};
```

And then making sure /var/lib/private/esphome was owned by `esphome:esphome`.

This is a bit of a blunt instrument and possibly not all of that is necessary, but hopefully it helps someone.
