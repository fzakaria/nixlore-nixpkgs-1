From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Aria2 module settings
Date: Sat, 15 Jun 2024 10:49:50 +0000
Message-ID: <303429.c2169299470@nixpkgs.nixlore.dev>
In-Reply-To: <303429@nixpkgs.nixlore.dev>
References: <303429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303429#issuecomment-2169299470
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for breaking your config, can you change that to:
```
  services.aria2 = {
    enable = true;
    rpcSecretFile = "${pkgs.writeText "aria" "aria2rpc\n"}";
    settings = { };
  };
```
