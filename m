From: "walseb" <walseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox NixExtensions no longer works after upgrading to 23.11
Date: Thu, 02 Jan 2025 03:44:35 +0000
Message-ID: <273509.c2567259864@nixpkgs.nixlore.dev>
In-Reply-To: <273509@nixpkgs.nixlore.dev>
References: <273509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273509#issuecomment-2567259864
X-GitHub-Login: walseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jshcmpbll 

So you are getting an error about the `requireSigning` attribute missing?

I install extensions like this:
```
let
  myExtensions = with firefoxGeneratedExtensions; [
    plasma-integration
    ..
  ];
  firefoxSettings = {
    "xpinstall.signatures.required" = false;
    .. 
  };
in
  programs.firefox.profiles = {
          default = lib.mkForce {
            extensions = myExtensions;
            settings = firefoxSettings;
            ...
          };
        };
```

Then I simply run `firefox-devedition` without any overrides. It works, but I have to manually enable them inside of Firefox the first time I use them.
