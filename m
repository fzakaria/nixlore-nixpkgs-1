From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vesktop: failure to launch
Date: Fri, 23 May 2025 04:19:01 +0000
Message-ID: <410022.c2903202043@nixpkgs.nixlore.dev>
In-Reply-To: <410022@nixpkgs.nixlore.dev>
References: <410022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410022#issuecomment-2903202043
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this is [actually a chromium bug](https://github.com/electron/electron/issues/32760#issuecomment-2750550343). Could you try using an older version like so?

```nix
{ pkgs, ... }:

{
  environment.systemPackages = [
    (pkgs.vesktop.override { electron = pkgs.electron_34; })
  ];  
}
```

`electron_36` (soon to be the default?) may also work

Alternatively, it seems this problem stems from hardware acceleration, so disabling that (in Vesktop's settings. It won't respect normal Electron/Chromium flags) might fix it
