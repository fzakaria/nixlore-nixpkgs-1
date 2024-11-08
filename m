From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {apache,caddy,nginx}: not "before" ACME certs using DNS validation
Date: Fri, 08 Nov 2024 01:58:38 +0000
Message-ID: <336412.c2463603988@nixpkgs.nixlore.dev>
In-Reply-To: <336412@nixpkgs.nixlore.dev>
References: <336412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336412#issuecomment-2463603988
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That test failure took me a while to figure out!  
Basically Nginx and acme-example.test started at the same time. And (un)luckily we hit the race that causes: Nginx loaded the ACME cert (`fullchain.pem`), but the self-signed key (`key.pem`):
```plain
webserver # [  190.411673] acme-example.test-start[3532]: + cp -vp certificates/_.example.test.crt out/fullchain.pem
webserver # [  190.421142] acme-example.test-start[3589]: 'certificates/_.example.test.crt' -> 'out/fullchain.pem'
webserver # [  190.423763] acme-example.test-start[3532]: + cp -vp certificates/_.example.test.key out/key.pem
webserver # [  190.429723] nginx-pre-start[3585]: nginx: [emerg] SSL_CTX_use_PrivateKey("/var/lib/acme/example.test/key.pem") failed (SSL: error:05800074:x509 certificate routines::key values mismatch)
webserver # [  190.432682] nginx-pre-start[3585]: nginx: configuration file /nix/store/ycs2rnjbhzqlm4q9fjr3w2l7cs994n6g-nginx.conf test failed
webserver # [  190.436718] acme-example.test-start[3590]: 'certificates/_.example.test.key' -> 'out/key.pem'
```

I made the web servers start explicitly after the DNS validated certs.  
Users can decide if they want a stronger dependency to guarantee the self-signed certs are never used. (I have Nginx require the certs in my config).
