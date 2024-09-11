From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/samba: migrate to structural settings (RFC42)
Date: Wed, 11 Sep 2024 20:44:45 +0000
Message-ID: <302681.c2344667910@nixpkgs.nixlore.dev>
In-Reply-To: <302681@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681#issuecomment-2344667910
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu Hello, thank you for pointing this out.

The [smb.conf documentation](https://www.samba.org/samba/docs/current/man-html/smb.conf.5.html) does not mention anything about the section ordering, especially regarding the special global section.

But yes indeed, you're right, I was able to reproduce the issue you mentioned with the following configuration:

```nix
  services.samba = {
    enable = true;
    openFirewall = true;
    settings = {
      global = {
        "guest ok" = true;
      };
      "public" = {
        "path" = "/public";
        "browseable" = "yes";
        "comment" = "Public samba share.";
      };
      "Shared" = {
        "path" = "/shared";
        "browseable" = "yes";
        "comment" = "Shared samba share.";
      };
    };
  };
};
```

In this configuration, the public share will allow guest access, while the Shared share won't.

I see a few possible ways to address this issue:

* Split the settings into `globalSettings` and `shareSettings`, ensuring that `globalSettings` appears first in the configuration file and `shareSettings` after.
* Use a customized version of `pkgs.formats.iniWithGlobalSection` to automatically place the `global` section (and its `[global]` header) at the top of the configuration file.
* Revert the PR and restore the previous behavior (no RFC42).

Does anyone have any other ideas?

Unfortunately, I’m not available to work on this today.
Does anyone have any thoughts on whether we should consider reverting my PR, or we wait for me to work on a fix to be merged in a few days?
