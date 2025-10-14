From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Tue, 14 Oct 2025 10:50:52 +0000
Message-ID: <421125.rc2428719656@nixpkgs.nixlore.dev>
In-Reply-To: <421125.rc2428380171@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.rc2428380171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2428719656
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix

flatten is just used where people specify the following, in order to make a single element a list of this single element:

```
  srcs = fetchurl {
    url = "https://web.archive.org/web/20250416013207/https://www.banana.ch/accounting/files/bananaplus/exe/bananaplus.tgz";
    hash = "sha256-5GewPGOCyeS6faL8aMUZ/JDUUn2PGuur0ws/7nlNX6M=";
  };
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ba/banana-accounting/package.nix#L20-L23
