From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_rnnoise_2021-01-22_=E2=86=92_0.2?=
Date: Tue, 16 Apr 2024 11:08:44 +0000
Message-ID: <304433.c2058831784@nixpkgs.nixlore.dev>
In-Reply-To: <304433@nixpkgs.nixlore.dev>
References: <304433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304433#issuecomment-2058831784
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively you could use `srcs` instead of a separate model + `src`.

While we are at it, we should be using the main repository instead just Microsoft GitHub which is explicitly listed as a mirror, not the primary code forge. Something like

```nix
{
  srcs = [
    (fetchzip {
      name = "…";
      urls = [
        "https://gitlab.xiph.org/xiph/rnnoise/-/archive/v${finalAttrs.version}/rnnoise-v${finalAttrs.version}.tar.gz"
        "https://github.com/xiph/rnnoise/archive/v${finalAttrs.version}.tar.gz"
      ];
      hash = "…";
    })
    (fetchurl {
      # model
    })
  ];
}
```

Referencing both mirrors would be more resilient for when one of these platforms goes down.
