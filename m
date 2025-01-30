From: "obsoleszenz" <obsoleszenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwax: init at version 1.9
Date: Thu, 30 Jan 2025 17:14:34 +0000
Message-ID: <377421.c2625095375@nixpkgs.nixlore.dev>
In-Reply-To: <377421@nixpkgs.nixlore.dev>
References: <377421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377421#issuecomment-2625095375
X-GitHub-Login: obsoleszenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just figured out a problem, the paths for loadings fonts are hardcoded in xwax, more exactly in
interface.c
```
static const char *font_dirs[] = {
    "/usr/X11R6/lib/X11/fonts/TTF",
    "/usr/share/fonts/truetype/ttf-dejavu/",
    "/usr/share/fonts/ttf-dejavu",
    "/usr/share/fonts/dejavu",
    "/usr/share/fonts/TTF",
    "/usr/share/fonts/truetype/dejavu",
    "/usr/share/fonts/truetype/ttf-dejavu",
    NULL
};
```

It seems to not support fontconfig or any env variable with which we could overwrite it. I will try to patch interface.c.

EDIT: Done
