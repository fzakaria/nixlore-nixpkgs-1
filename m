From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue: VentoyGUI missing & no app shortcut created..
Date: Fri, 19 Jan 2024 12:35:18 +0000
Message-ID: <282036.c1900337995@nixpkgs.nixlore.dev>
In-Reply-To: <282036@nixpkgs.nixlore.dev>
References: <282036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282036#issuecomment-1900337995
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only difference between `ventoy` and `ventoy-full` is that the `-full` version has support for a few additional features: https://github.com/NixOS/nixpkgs/blob/ac9ae3e1f8c1504b2a55ad6b67b4794d56ebc978/pkgs/top-level/all-packages.nix#L2135-L2141

It looks like the GUI isn't enabled for either version, as either `withGtk3` or `withQt5` is required to enable that.

You should be able to enable the GUI in your own configuration by using:

```nix
# either ventoy-full or ventoy
pkgs.ventoy-full.override {
  # either withGtk3 or withQt5
  withGtk3 = true;
}
```
