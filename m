From: "bmrips" <bmrips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davmail: Fails to work with JavaFX reliant setups
Date: Thu, 14 Aug 2025 22:02:32 +0000
Message-ID: <417433.c3189983223@nixpkgs.nixlore.dev>
In-Reply-To: <417433@nixpkgs.nixlore.dev>
References: <417433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417433#issuecomment-3189983223
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even with a JRE with JavaFX enabled (see below), Davmail doesn't find it, i.e. I get the same error message.
> 
> pkgs.davmail.override {
>   jre = pkgs.jdk.override { enableJavaFX = true; };
> }

My fault, I just didn't see that not JRE, but Zulu is used by default. With the following override, the builtin browser actually works:

```nix
pkgs.davmail.override {
  zulu = pkgs.zulu11.override { enableJavaFX = true; };
}
```
