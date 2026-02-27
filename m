From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts: clean up file names
Date: Fri, 27 Feb 2026 10:51:02 +0000
Message-ID: <290000.c3972182387@nixpkgs.nixlore.dev>
In-Reply-To: <290000@nixpkgs.nixlore.dev>
References: <290000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290000#issuecomment-3972182387
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They should not try to do their own filtering of `noto-fonts` We have a special argument for that in `noto-fonts` they should make use of that like this, for example:

```nix
noto-fonts.override {
    variants = [
      "Noto Kufi Arabic"
      "Noto Naskh Arabic UI"
      "Noto Naskh Arabic"
      "Noto Sans Arabic UI"
      "Noto Sans Arabic"
    ];
}
```
