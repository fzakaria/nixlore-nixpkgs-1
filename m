From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rust-cbindgen: 0.26.0 -> 0.27.0
Date: Sun, 11 Aug 2024 14:59:40 +0000
Message-ID: <333802.c2282788660@nixpkgs.nixlore.dev>
In-Reply-To: <333802@nixpkgs.nixlore.dev>
References: <333802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333802#issuecomment-2282788660
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] mesa
- [x] firefox-{,esr-128-,esr-115-}unwrapped: breaks the build of webrender
  ```
  firefox-unwrapped> thread 'main' panicked at src/bindgen/config.rs:1125:34:
  firefox-unwrapped> called `Result::unwrap()` on an `Err` value: "Couldn't parse config file: TOML parse error at line 363, column 1\n    |\n363 | \"Keyframe\" = \"Keyframe\"\n    | ^\nduplicate key `Keyframe` in table `export.rename`\n."
  firefox-unwrapped> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
  firefox-unwrapped> 
  firefox-unwrapped> make[2]: *** [backend.mk:604: layout/style/.deps/ServoStyleConsts.h.stub] Error 101
  ```
  https://bugzilla.mozilla.org/show_bug.cgi?id=1912663
