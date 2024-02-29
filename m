From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.ddcutil` should set up a working `ddcutil`
Date: Thu, 29 Feb 2024 20:13:36 +0000
Message-ID: <292049.c1971881772@nixpkgs.nixlore.dev>
In-Reply-To: <292049@nixpkgs.nixlore.dev>
References: <292049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292049#issuecomment-1971881772
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that as of ddcutil 2.0, installation generally takes care of ensuring that driver i2c-dev is loaded and that the logged on uses has read/write access to /dev/i2c devices associated with displays. See the [release notes for version 2.0.0](http://www.ddcutil.com/release_notes/).

Is that actually going to be done by the nixpkgs install, though? If I understand correctly, @ElvishJerricco and @rnhmjoj think that installing this package should *not* load i2c. I agree, with an additional caveat: enabling `programs.foo` should install `programs.foo.package` and apply all the necessary side effects to get `foo` working standalone, without any more manual work. Installing `pkgs.foo`, on the other hand, should not have any side effects other than installing the package files in the Nix store. That way, foo's files can be used by other packages which *don't* depend on the extra side effects of `programs.foo`.
