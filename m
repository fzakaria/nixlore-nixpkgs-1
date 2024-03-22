From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: nginx: setting `forceSSL` and `listen` can be silently weird
Date: Fri, 22 Mar 2024 19:32:16 +0000
Message-ID: <293897.c2015778072@nixpkgs.nixlore.dev>
In-Reply-To: <293897@nixpkgs.nixlore.dev>
References: <293897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293897#issuecomment-2015778072
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, no, this variant will not be correct.
The correct variant is to add a port without ssl support:
```
  listen = [
    { addr = "0.0.0.0"; port = 80; ssl = false; }
    { addr = "0.0.0.0"; port = 443; ssl = true; }
  ];
```
