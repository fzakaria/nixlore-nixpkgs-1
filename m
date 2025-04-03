From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: activitywatch: newer xlib dependency causing process to fail
Date: Thu, 03 Apr 2025 22:26:02 +0000
Message-ID: <395872.c2777130128@nixpkgs.nixlore.dev>
In-Reply-To: <395872@nixpkgs.nixlore.dev>
References: <395872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395872#issuecomment-2777130128
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying the following overlay for now:
```nix
pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [ (pyfinal: pyprev: {
  xlib = pyprev.xlib.overridePythonAttrs (oldAttrs: {
    patches = [ 
      # https://github.com/NixOS/nixpkgs/issues/395872
      (pkgs.fetchpatch {
        name = "xlib-fix-randr-error";
        url = "https://github.com/python-xlib/python-xlib/pull/242/commits/52800b1925c0e15a6d97487750db490f064376d8.patch";
        hash = "sha256-uAaVEOX8227BV+qeYG0tf0sByg4LN2BvfapKkogY4UY=";
      })
    ];
  });
})];
```
