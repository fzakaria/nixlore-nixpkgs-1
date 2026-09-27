From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cloudflared: move igress type from attrset to list of attrsets
Date: Sun, 27 Sep 2026 13:17:45 +0000
Message-ID: <417377.c5856205787@nixpkgs.nixlore.dev>
In-Reply-To: <417377@nixpkgs.nixlore.dev>
References: <417377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417377#issuecomment-5856205787
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know if your implementation respects order [@arunoruto](https://github.com/arunoruto) ?

AFAIK it does. Nix doesn't remember how keys were sorted in an attrset (sorts it alphabetically), but it does remember how a list is sorted tho. For example:
```repl
> builtins.attrNames { "ssh.example.com" = 1; "*.example.com" = 2; "a.example.com" = 3; }
[ "*.example.com" "a.example.com" "ssh.example.com" ]
```

So using my list approach would solve your issue. I guess I could make PR and see what the opinion is about it. I am only not sure how to handle the previous way of using the ingress config. Support both ways or make the old implementation deprecated...
