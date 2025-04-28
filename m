From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: 4.0.1 -> 4.0.2
Date: Mon, 28 Apr 2025 13:25:02 +0000
Message-ID: <395627.c2835240662@nixpkgs.nixlore.dev>
In-Reply-To: <395627@nixpkgs.nixlore.dev>
References: <395627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395627#issuecomment-2835240662
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be that `prisma-engine` version used is now not compatible with zipline? I'm getting this error:
```
zipline[506]: [2025-04-28T15:19:37 INFO   server] starting zipline mode="production" version="4.0.2" argv=[]
zipline[506]: [2025-04-28T15:19:38 ERROR  migrations] failed to apply migrationsError: Error in RPC
zipline[506]:  Request: {
zipline[506]:   "id": 1,
zipline[506]:   "jsonrpc": "2.0",
zipline[506]:   "method": "applyMigrations",
zipline[506]:   "params": {
zipline[506]:     "migrationsDirectoryPath": "/nix/store/6qcvjg5p8m734ld8slzrldiq9cy3m416-zipline-4.0.2/share/zipline/prisma/migrations"
zipline[506]:   }
zipline[506]: }
zipline[506]: Response: {
zipline[506]:   "jsonrpc": "2.0",
zipline[506]:   "error": {
zipline[506]:     "code": -32602,
zipline[506]:     "message": "Invalid params: missing field `migrationsList`."
zipline[506]:   },
zipline[506]:   "id": 1
zipline[506]: }
zipline[506]: Invalid params: missing field `migrationsList`.
systemd[1]: zipline.service: Main process exited, code=exited, status=1/FAILURE
```
anyone else?
