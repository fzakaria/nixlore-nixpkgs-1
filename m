From: "JayRovacsek" <JayRovacsek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slumber: init at 1.0.1
Date: Thu, 02 May 2024 06:57:12 +0000
Message-ID: <308200.c2089748545@nixpkgs.nixlore.dev>
In-Reply-To: <308200@nixpkgs.nixlore.dev>
References: <308200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308200#issuecomment-2089748545
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So confirmed the addition of (note the below is likely overkill and I'm yet to trim the inclusions to get to a minimal set):
```nix
buildInputs = with darwin.apple_sdk.frameworks; [ AppKit Security CoreFoundation CoreService ];
```

I was able to build on darwin, but failed tests:
```
template::tests::test_triggered_request::case_2_expire_empty
template::tests::test_triggered_request::case_3_expire_with_duration
template::tests::test_triggered_request::case_4_always_no_history
template::tests::test_triggered_request::case_5_always_with_history
tui::view::common::template_preview::tests::test_template_stitch
tui::view::state::persistence::tests::test_persistent
```
