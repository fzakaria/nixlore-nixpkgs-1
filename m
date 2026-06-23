From: "ismay-tue" <ismay-tue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jdk24: openjdk-24.0.1+9 build failure on java.lang.IllegalArgumentException duplicate element jdk.jsobject
Date: Tue, 23 Jun 2026 08:26:03 +0000
Message-ID: <412283.c4777230604@nixpkgs.nixlore.dev>
In-Reply-To: <412283@nixpkgs.nixlore.dev>
References: <412283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412283#issuecomment-4777230604
X-GitHub-Login: ismay-tue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those running into this like me, who need a temporary fix while this is being handled, this worked for me (taken from my devenv.nix):

```
  languages.java = {
    enable = true;
    maven.enable = true;
    jdk.package = (pkgs.zulu25.override { enableJavaFX = true; });
  };
```
