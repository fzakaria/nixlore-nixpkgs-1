From: "PgBiel" <PgBiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Fri, 22 Mar 2024 05:05:27 +0000
Message-ID: <284010.c2014360639@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-2014360639
X-GitHub-Login: PgBiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the tests, assuming it's indeed just not finding the fonts, it's possible that this line is the culprit:

https://github.com/zed-industries/zed/blob/6d5787cfdc53441edaba5b2c5d82a7aeafd53e1e/crates/gpui/src/platform/linux/text_system.rs#L40

We can see that `cosmic-text` is using the `fontdb` crate to find fonts:

https://github.com/pop-os/cosmic-text/blob/b08676909f882f553ab574601b35b58276a52458/src/font/system.rs#L204-L208

While `fontdb` itself looks for fonts either through fontconfig or through `/usr/share/fonts`-like locations on Linux: https://github.com/RazrFalcon/fontdb/blob/a5aca846d22e8485151180f68743a7981ee0e7ee/src/lib.rs#L396-L416

Regarding fontconfig specifically, support for it has to be explicitly enabled through the `fontconfig` flag, and either way it will only scrape fontconfig configuration files in some predefined locations, though those locations can be overridden with the `FONTCONFIG_FILE` environment variable (https://github.com/RazrFalcon/fontdb/blob/a5aca846d22e8485151180f68743a7981ee0e7ee/src/lib.rs#L418-L454).

However, `cosmic-text` does enable the `fontdb/fontconfig` feature by default (https://github.com/pop-os/cosmic-text/blob/b08676909f882f553ab574601b35b58276a52458/Cargo.toml#L37-L39), and Zed's `gpui` crate doesn't change `cosmic-text`'s features (https://github.com/zed-industries/zed/blob/6d5787cfdc53441edaba5b2c5d82a7aeafd53e1e/crates/gpui/Cargo.toml#L104).

So, all we need to do is ensure that `fontdb` is looking at the proper locations. Within the derivation, during the check phase, we can point the `FONTCONFIG_FILE` environment variable to some file in the Nix store with font information, or find some other solution for fonts to properly work. First thing I'd do, though, would be to try to add the fonts as build inputs and work from there.
