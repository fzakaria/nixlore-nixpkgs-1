From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: wuimg
Date: Mon, 12 May 2025 01:39:49 +0000
Message-ID: <405934.c2870478048@nixpkgs.nixlore.dev>
In-Reply-To: <405934@nixpkgs.nixlore.dev>
References: <405934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405934#issuecomment-2870478048
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@2goodAP I had also tried this. The problem seems to be that there is a dependency on both `icu-uc` and `icu-i18n`, but the meson file only lists the dependency on `icu-i18n`. The solution for me was adding this replacement, although I'm not sure if a patch would be better:

```nix
substituteInPlace src/meson.build --replace-fail \
      "dependency('icu-i18n')," "dependency('icu-i18n'), dependency('icu-uc'),"
```

In either case, I still can't get the Wayland backend working on my setup, either on NixOS or another Linux.
