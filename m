From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysqlTestHook: init
Date: Thu, 23 Nov 2023 21:08:29 +0000
Message-ID: <269457.c1824902718@nixpkgs.nixlore.dev>
In-Reply-To: <269457@nixpkgs.nixlore.dev>
References: <269457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269457#issuecomment-1824902718
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

configuring passwords as suggested by the docs does not work reliably *depending on the client* due to how messed up user management is. for some clients (eg `mysql`) it works as is, others (eg `syncstorage-rs`) need the user created `@localhost` explicitly or authentication will fail. creating the user twice (once `@localhost` and once `@'%'`) does solve that, and with that done the hook works fine for syncstorage tests (though we'd also set setup sql in practice because syncstorage wants two databases. *sigh*)
