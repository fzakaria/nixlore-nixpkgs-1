From: "ilsubyeega" <ilsubyeega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox Dev Edition: Fails to set WM_CLASS correctly
Date: Thu, 08 May 2025 04:03:31 +0000
Message-ID: <404018.c2861682062@nixpkgs.nixlore.dev>
In-Reply-To: <404018@nixpkgs.nixlore.dev>
References: <404018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404018#issuecomment-2861682062
X-GitHub-Login: ilsubyeega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `firefox-devedition-bin` @ `master` branch, `MOZ_APP_REMOTINGNAME="firefox-developer-edition" firefox-developer-edition` works for me. 

Just in case, While `firefox-devedition` creates a `firefox-devedition` binary, `firefox-devedition-bin` creates a `firefox-developer-edition` binary.

```bash
[sob@t14:/tmp/f]$ nix build nixpkgs#firefox-devedition --out-link firefox-devedition -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz
[sob@t14:/tmp/f]$ nix build nixpkgs#firefox-devedition-bin --out-link firefox-devedition-bin -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz

[sob@t14:/tmp/f]$ cat firefox-devedition/lib/firefox/application.ini | grep RemotingName
RemotingName=firefox-dev

[sob@t14:/tmp/f]$ cat firefox-devedition-bin/lib/firefox-bin-138.0b9/application.ini | grep RemotingName
RemotingName=firefox-dev

[sob@t14:/tmp/f]$ ls firefox-devedition/bin
firefox-devedition

[sob@t14:/tmp/f]$ ls firefox-devedition-bin/bin
firefox-developer-edition
```
