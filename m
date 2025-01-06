From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nginx option defaultListen doesn't consider unix socket paths
Date: Mon, 06 Jan 2025 10:42:58 +0000
Message-ID: <370905.c2572842848@nixpkgs.nixlore.dev>
In-Reply-To: <370905@nixpkgs.nixlore.dev>
References: <370905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370905#issuecomment-2572842848
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, is something like the following ok?

```nix
optionals (hasSSL || vhost.rejectSSL) 
     (map (listen: { port = lib.mkIf !(lib.strings.hasPrefix "unix:" cfg.addr) cfg.defaultSSLListenPort; ssl = true; } // listen) 
     [..]
```
