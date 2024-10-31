From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: allow custom java -Xmx value
Date: Thu, 31 Oct 2024 13:01:58 +0000
Message-ID: <352597.c2449791072@nixpkgs.nixlore.dev>
In-Reply-To: <352597@nixpkgs.nixlore.dev>
References: <352597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352597#issuecomment-2449791072
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can check by building and looking at INI file:

```
nix-build --expr '(import ./. {}).dbeaver-bin.override { settings = { "Xmx" = "2048m"; }; }'
cat /nix/store/gxf1xjy5a2zp4mar9v95abc6q1p2msal-dbeaver-bin-24.2.3/opt/dbeaver/dbeaver.ini
```

Notice line:

```
-Xmx2048m
```
