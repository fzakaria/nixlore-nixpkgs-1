From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Sat, 23 Aug 2025 22:53:33 +0000
Message-ID: <425219.c3217461080@nixpkgs.nixlore.dev>
In-Reply-To: <425219@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#issuecomment-3217461080
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot build `anki[-sync-server]` anymore:
```
error: unicode codepoint changing visible direction of text present in literal
     --> /build/source/target/x86_64-unknown-linux-gnu/release/build/anki_i18n-02f920c6e0cb61b8/out/strings.rs:75942:21
      |
75942 |           "addons" => r##"addons-possibly-involved = افزونههای احتمالا دخیل: { $addons }
      |  _____________________^
75943 | | addons-failed-to-load =
75944 | |     خطا در بارگذاری افزونههای نصب شده. اگر مشکل ادامه داشت، لطفا به مسیر ابزارها>افزونهها در نوار ابزار مراجعه کرده، و افزونهها ر...یرفع
...     |
75970 | | addons-configuration = �پیکربندی
      | |                        - '\u{202b}'
...     |
76017 | | addons-choose-update-update-all = بروزرسانی همه
76018 | | "##,
      | |___^ this literal contains an invisible unicode text flow control codepoint
      |
      = note: these kind of unicode codepoints change the way text flows on applications that support them, but can cause confusion because they change the order of characters on the screen
      = note: `#[deny(text_direction_codepoint_in_literal)]` on by default
      = help: if their presence wasn't intentional, you can remove them
help: if you want to keep them but make them visible in your source code, you can escape them
```
