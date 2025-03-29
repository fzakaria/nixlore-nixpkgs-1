From: "BuyMyMojo" <BuyMyMojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot-mono: Couldn't find a valid ICU package installed on the system
Date: Sat, 29 Mar 2025 14:13:40 +0000
Message-ID: <393332.c2763385030@nixpkgs.nixlore.dev>
In-Reply-To: <393332@nixpkgs.nixlore.dev>
References: <393332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393332#issuecomment-2763385030
X-GitHub-Login: BuyMyMojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

following the same steps my Godot still decides to not open even after the project is made,

`LD_DEBUG=files /nix/store/1nqkg50ljc7rxvhg58f8iws7nqb5mwxa-dotnet-sdk-8.0.114/share/dotnet/dotnet --info 2>&1 | grep libicui18` outputs nothing since

full output without grep:
https://gist.github.com/BuyMyMojo/56577b22704288ee8be8f3a42b032a40#file-dotnet-info-log [[archive]](https://web.archive.org/web/20250329141128/https://gist.github.com/BuyMyMojo/56577b22704288ee8be8f3a42b032a40#file-dotnet-info-log)

I get the same output for nix path-info as you however:

```bash
nix path-info --recursive /nix/store/1nqkg50ljc7rxvhg58f8iws7nqb5mwxa-dotnet-sdk-8.0.114 | grep icu                                                                                                                                                                                                     0.326s 01:02
/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1
```


strace also outputs nothing with grep so here is the full output for that:
https://gist.github.com/BuyMyMojo/56577b22704288ee8be8f3a42b032a40#file-strace-log [[archive]](https://web.archive.org/web/20250329141128/https://gist.github.com/BuyMyMojo/56577b22704288ee8be8f3a42b032a40#file-strace-log)
