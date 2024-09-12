From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: ensure global section is always first
Date: Thu, 12 Sep 2024 17:07:14 +0000
Message-ID: <341257.r2300935933@nixpkgs.nixlore.dev>
In-Reply-To: <341257@nixpkgs.nixlore.dev>
References: <341257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341257#pullrequestreview-2300935933
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you very much for your help!
Sorry I was not very available yesterday to fix that.

I tested the fix, it works perfectly!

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
      "path" = "/private";
      "browseable" = "yes";
      "comment" = "Shared samba share.";
    };
  };
};
```

The Shared and public shares in this configuration are now allowing guest access.

Reviewed-by: anthonyroussel <anthonyroussel@users.noreply.github.com>
