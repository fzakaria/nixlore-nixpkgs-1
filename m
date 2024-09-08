From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: revert default values
Date: Sun, 08 Sep 2024 17:49:56 +0000
Message-ID: <340500.c2336768893@nixpkgs.nixlore.dev>
In-Reply-To: <340500@nixpkgs.nixlore.dev>
References: <340500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340500#issuecomment-2336768893
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Test 1 with default values

```nix
services.samba = {
  enable = true;
  settings = {
    "public" = {
      "path" = "/public";
      "read only" = true;
      "browseable" = "yes";
      "guest ok" = "yes";
      "comment" = "Public samba share.";
    };
  };
};
```

results in /etc/samba/smb.conf

```ini
[global]
invalid users=root
passwd program=/run/wrappers/bin/passwd %u
security=user

[public]
browseable=yes
comment=Public samba share.
guest ok=yes
path=/public
read only=true
```

### Test 2 with global setting overrides

```nix
services.samba = {
  enable = true;
  settings = {
    "global" = {
      "invalid users" = [ "root" "nixos-user" ];
      "passwd program" = "/dev/null";
      "security" = "ads";
    };
    "public" = {
      "path" = "/public";
      "read only" = true;
      "browseable" = "yes";
      "guest ok" = "yes";
      "comment" = "Public samba share.";
    };
  };
};
```

results in /etc/samba/smb.conf

```ini
[global]
invalid users=root nixos-user
passwd program=/dev/null
security=ads

[public]
browseable=yes
comment=Public samba share.
guest ok=yes
path=/public
read only=true
```

Default values are now back :heavy_check_mark:
