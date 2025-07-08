From: "TheCataliasTNT2k" <TheCataliasTNT2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow Nginx w/ ACME certs & only proxyprotocol listeners
Date: Tue, 08 Jul 2025 10:03:45 +0000
Message-ID: <414331.c3048215576@nixpkgs.nixlore.dev>
In-Reply-To: <414331@nixpkgs.nixlore.dev>
References: <414331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414331#issuecomment-3048215576
X-GitHub-Login: TheCataliasTNT2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found another solution to this problem:

Configure the (second) nginx like this:
```
    defaultListen = [
      {addr = "127.0.0.1"; proxyProtocol = true; port = config.ports.nginx-https; ssl = true;}
      {addr = "127.0.0.1"; port = 1; ssl = true;}
      {addr = "0.0.0.0"; port = 80; ssl = false;}
    ];
```

This does provide a "non proxy protocol listener" for all vhosts (if not overriden in the vhosts itself).
Even though, the port 1 listener will never actually receive http traffic, this will prevent the assert block from failing.
You could also use any other port with any ip you want.
