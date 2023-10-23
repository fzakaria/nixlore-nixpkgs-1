From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plantuml-server service failing to start
Date: Mon, 23 Oct 2023 20:25:52 +0000
Message-ID: <262893.c1775965163@nixpkgs.nixlore.dev>
In-Reply-To: <262893@nixpkgs.nixlore.dev>
References: <262893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262893#issuecomment-1775965163
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've asked the developers for input. If anyone here has ideas how to make this work or whether we should downgrade to Jetty 11, I'm happy for inputs.

I was able to reproduce the problem with these commands:

```
nix build github:NixOS/nixpkgs/nixos-unstable#jdk -o jdk
nix build github:NixOS/nixpkgs/nixos-unstable#jetty -o jetty
nix build github:NixOS/nixpkgs/nixos-unstable#plantuml-server -o plantuml-server
jdk/bin/java -jar jetty/start.jar --module=deploy,http,jsp jetty.home=$PWD/jetty jetty.base=$PWD/plantuml-server
```

Using Jetty 11 from NixOS 23.05 it works as expect (web app can be accessed on localhost:8080/plantuml)

```
nix build github:NixOS/nixpkgs/nixos-23.05#jetty -o jetty
```
