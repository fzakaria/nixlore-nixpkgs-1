From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sioyek fails to launch
Date: Tue, 15 Oct 2024 07:08:01 +0000
Message-ID: <348694.c2413067829@nixpkgs.nixlore.dev>
In-Reply-To: <348694@nixpkgs.nixlore.dev>
References: <348694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348694#issuecomment-2413067829
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly related to https://github.com/NixOS/nixpkgs/pull/283813#issuecomment-2039042378. Does the following overlay fix the issue?

```nix
final: prev:

{
  sioyek = prev.sioyek.overrideAttrs (previousAttrs: {
    buildInputs = previousAttrs.buildInputs ++ [ final.qt6.wayland ];
  });
}
```
