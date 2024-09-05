From: "tinou98" <tinou98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: firefox-[beta/devedition]-unwrapped-130.0b2
Date: Thu, 05 Sep 2024 21:34:28 +0000
Message-ID: <339824.c2332666484@nixpkgs.nixlore.dev>
In-Reply-To: <339824@nixpkgs.nixlore.dev>
References: <339824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339824#issuecomment-2332666484
X-GitHub-Login: tinou98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the relevant error from the logs is :
```
thread 'main' panicked at src/bindgen/config.rs:1125:34:
called `Result::unwrap()` on an `Err` value: 
Couldn't parse config file: TOML parse error at line 364, column 1
    |
364 | \"Keyframe\" = \"Keyframe\"
    | ^
      duplicate key `Keyframe` in table `export.rename`.
```

The source file (`servo/ports/geckolib/cbindgen.toml`) is erroneous on 130.0b2, but also in b3 and b4. It seems to be fixed since 130.0b5
