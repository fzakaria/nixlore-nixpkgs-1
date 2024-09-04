From: "volfyd" <volfyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prl-tools: init Rosetta support
Date: Wed, 04 Sep 2024 23:49:19 +0000
Message-ID: <334661.c2330336481@nixpkgs.nixlore.dev>
In-Reply-To: <334661@nixpkgs.nixlore.dev>
References: <334661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334661#issuecomment-2330336481
X-GitHub-Login: volfyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone wants to test this idea, this snippet will let you try out `prlbinfmtconfig` without needing to merge the commits on this PR:

I will update when I have a chance to actually test the functionality.

```
  hardware.parallels.package = config.boot.kernelPackages.prl-tools.overrideAttrs (
    old: {
      installPhase =
        builtins.replaceStrings
        ["install -Dm755 ../../tools/prlfsmountd.sh $out/sbin/prlfsmountd"]
        [
          ''
            install -Dm755 ../../tools/prlfsmountd.sh $out/sbin/prlfsmountd
            install -Dm755 ../../tools/prlbinfmtconfig.sh $out/sbin/prlbinfmtconfig
          ''
        ]
        old.installPhase;
    }
  );
```
