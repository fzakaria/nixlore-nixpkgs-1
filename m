From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/samba: migrate to structural settings (RFC42)
Date: Wed, 11 Sep 2024 21:18:18 +0000
Message-ID: <302681.c2344719541@nixpkgs.nixlore.dev>
In-Reply-To: <302681@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681#issuecomment-2344719541
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anthonyroussel 

There is no need to split the section from a user perspective. We can also do this via somthing along the lines of:

```
  globalSettings = { global = cfg.settings.global; };
  shareSettings = builtins.removeAttrs cfg.settings [ "global" ];
```

However I'm not sure how to tell `formats.ini` to put this two attrsets in the right order.
