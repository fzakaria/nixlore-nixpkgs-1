From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kanidm: unixd support v2 config
Date: Sun, 23 Mar 2025 17:59:05 +0000
Message-ID: <391080.c2746340686@nixpkgs.nixlore.dev>
In-Reply-To: <391080@nixpkgs.nixlore.dev>
References: <391080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391080#issuecomment-2746340686
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 My config currently has to look like this which is silly:

```
unixSettings = {
  pam_allowed_login_groups = cfg.allowedGroups;
  version = "2";
  kanidm = {
    pam_allowed_login_groups = cfg.allowedGroups;
    map_group = [
      {
        local = "wheel";
        "with" = "posix_wheel";
      }
    ];
  };
};
```
