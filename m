From: "max-privatevoid" <max-privatevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {apache,caddy,nginx}: not "before" ACME certs using DNS validation
Date: Sat, 09 Nov 2024 18:15:16 +0000
Message-ID: <336412.c2466378692@nixpkgs.nixlore.dev>
In-Reply-To: <336412@nixpkgs.nixlore.dev>
References: <336412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336412#issuecomment-2466378692
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can cause a service ordering cycle. I've noticed this problem with nginx, but I assume the other servers are also affected.

TL;DR: This happens when the (lexically) first certificate uses the `HTTP-01` challenge, and at least one other certificate uses a different challenge.

`security.acme` has the concept of a "leader" certificate. Apparently, account creation in `go-acme` is not a thing that can be done separately from retrieving a certificate. So what happens instead is one certificate (the first one in lexical order) is picked to be responsible for account creation, and all other certificates depend on it. Once the leader is done and the account has been created, all the other certificate requests can run in parallel.

This becomes a problem when `nginx.service` is ordered `Before` the leader certificate (i.e. if the leader certificate requires the web server to be up, such as when it uses the `HTTP-01` challenge) and also ordered `After` a non-leader certificate. The non-leader certificates are always ordered `After` the leader. The startup order would be `acme-nonleader.service` -> `nginx.service` -> `acme-leader.service` -> `acme-account-xxx.target` -> `acme-nonleader.service`.

This does not fail in the test, because the leader certificate there is a wildcard certificate for `example.test`.
