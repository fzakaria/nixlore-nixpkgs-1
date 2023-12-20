From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electron from-source headers are in the wrong format
Date: Wed, 20 Dec 2023 12:00:51 +0000
Message-ID: <275627.c1864356253@nixpkgs.nixlore.dev>
In-Reply-To: <275627@nixpkgs.nixlore.dev>
References: <275627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275627#issuecomment-1864356253
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be as simple as changing the file ending to .gz:

```
[yuka@yuyu:~/proj/nixpkgs]$ nix build -f . electron_28.headers

[yuka@yuyu:~/proj/nixpkgs]$ file $(readlink result)
/nix/store/qapanp31iygr3mab2aingddgy41fvzbl-node-v18.18.2-headers.tar.gz: gzip compressed data, max compression, from Unix, original size modulo 2^32 52971520

[yuka@yuyu:~/proj/nixpkgs]$ 

```

#275628
