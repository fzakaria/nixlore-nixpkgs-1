From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] openbao: add module and tests
Date: Tue, 04 Mar 2025 20:10:42 +0000
Message-ID: <386878.c2698790542@nixpkgs.nixlore.dev>
In-Reply-To: <386878@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878#issuecomment-2698790542
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am unclear why the postgres test is failing. Am getting the error:

```
machine # [   35.010869] systemd[1]: Started OpenBao server daemon.
machine # [   35.061260] postgres[1393]: [1393] ERROR:  permission denied for schema public at character 28
machine # [   35.061680] postgres[1393]: [1393] STATEMENT:  CREATE TABLE IF NOT EXISTS "openbao_kv_store" (parent_path TEXT COLLATE "C" NOT NULL,  path        TEXT COLLATE "C",  key         TEXT COLLATE "C",  value       BYTEA,  CONSTRAINT pkey PRIMARY KEY (path, key));
machine # [   35.062805] bao[1384]: Error initializing storage of type postgresql: failed to create table: ERROR: permission denied for schema public (SQLSTATE 42501)
machine # [   35.063918] bao[1384]: 2025-03-04T20:03:30.477Z [INFO]  proxy environment: http_proxy="" https_proxy="" no_proxy=""
machine # [   35.065916] systemd[1]: openbao.service: Main process exited, code=exited, status=1/FAILURE
machine # [   35.066358] systemd[1]: openbao.service: Failed with result 'exit-code'.
```

But we shouldn't be trying to create the table because it should already exist; the test creates it when initializing the database.

I have tried adding more database permissions, so far it hasn't helped.
