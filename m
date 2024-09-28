From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustup package that just packages rustup
Date: Sat, 28 Sep 2024 12:46:29 +0000
Message-ID: <344976.c2380629354@nixpkgs.nixlore.dev>
In-Reply-To: <344976@nixpkgs.nixlore.dev>
References: <344976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344976#issuecomment-2380629354
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can put the following into `environment.systemPackages` or home-manager:


```
(pkgs.runCommand "rustup" {} ''
  mkdir $out/bin
  ln -s ${lib.getBin rustup}/bin/rustup $out/bin/rustup
'')
```

It will create a wrapper package that only has the one binary in question.
