From: "rasmus-kirk" <rasmus-kirk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flood: init
Date: Wed, 03 Jan 2024 23:23:52 +0000
Message-ID: <269726.c1876103037@nixpkgs.nixlore.dev>
In-Reply-To: <269726@nixpkgs.nixlore.dev>
References: <269726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269726#issuecomment-1876103037
X-GitHub-Login: rasmus-kirk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Flood also supports stateful configuration of its auth/client configuration, which I _might_ encourage using instead of creating options which leak secrets to the Nix store (though that is a very weak argument...).

Added a [PR](https://github.com/jesec/flood/pull/717) for Flood for being able to pass the command line options as a JSON as well. They also compose, so you can set `qbittorrent.user = qbuser` and `extraConfig = ./path/to/config.json` where `config.json` contains:

```json
{
  "qbpass": "qbpassword"
}
```
