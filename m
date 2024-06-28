From: "mantvis" <mantvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rexml: 3.2.8 -> 3.3.0
Date: Fri, 28 Jun 2024 06:17:01 +0000
Message-ID: <319727.c2196218327@nixpkgs.nixlore.dev>
In-Reply-To: <319727@nixpkgs.nixlore.dev>
References: <319727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319727#issuecomment-2196218327
X-GitHub-Login: mantvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm on Nixos stable 24.05.2150.89c49874fb15
when running "rails new whatever" I get this error:
```
An error occurred while installing strscan (3.1.0), and Bundler cannot continue.
In Gemfile:
  selenium-webdriver was resolved to 4.22.0, which depends on
    rexml was resolved to 3.3.1, which depends on
      strscan
```
shell.nix
```nix
{ pkgs ? import <nixpkgs> {} }:
  pkgs.mkShellNoCC {
    packages = with pkgs; [ 
      ( ruby_3_2.withPackages (ps: with ps; [ rails ]))
    ];
}
```
Also tried:
`( ruby.withPackages (ps: with ps; [ rails ]))` - builds (ruby version: 3.1.5)
`( ruby_3_2.withPackages (ps: with ps; [ rails ]))` - fails (ruby version: 3.2.4)
`( ruby_3_3.withPackages (ps: with ps; [ rails ]))` - fails (ruby version: 3.3.2)
