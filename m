From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNSproxy as Quic server scenario
Date: Sat, 03 Aug 2024 16:13:46 +0000
Message-ID: <331797.c2266919014@nixpkgs.nixlore.dev>
In-Reply-To: <331797@nixpkgs.nixlore.dev>
References: <331797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331797#issuecomment-2266919014
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it should be possible to use [systemd credentials](https://systemd.io/CREDENTIALS/) to achieve this while keeping the dynamic user.
What options do you need for the QUIC server, is it `--tls-crt` and `--tls-key`?

I think I can make a new option (I need to test to make sure it is doable) like
```nix
services.dnsproxy.secretFlags = {
    tls-crt = "/path/to/cert";
    tls-key = "/path/to/key";
};
```
