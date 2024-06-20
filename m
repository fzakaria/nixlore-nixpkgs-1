From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: clean up wrapper, add options and format
Date: Thu, 20 Jun 2024 11:27:41 +0000
Message-ID: <321076.c2180444769@nixpkgs.nixlore.dev>
In-Reply-To: <321076@nixpkgs.nixlore.dev>
References: <321076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321076#issuecomment-2180444769
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of those packages except file is needed to run yazi.

> From the example above, having extraPackages = [ exiftool ]; will just replace [ file jq ... ].

This is what I want. What should a user do if they only need file?

```nix
yazi.override {
  withJq = false;
  withPoppler = false;
  withUnar = false;
  withFfmpegthumbnailer = false;
  withFd = false;
  withRipgrep = false;
  withFzf = false;
  withZoxide = false;
}
```

or

```nix
yazi.override { withRuntimeDeps = false; }
```

then install file globally. What a bad UX.
