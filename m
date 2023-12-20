From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 0.73.1 -> 0.74.0
Date: Wed, 20 Dec 2023 17:57:14 +0000
Message-ID: <275007.c1864900394@nixpkgs.nixlore.dev>
In-Reply-To: <275007@nixpkgs.nixlore.dev>
References: <275007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275007#issuecomment-1864900394
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suspected migrations fail when running postgresql 12. 

```
vm-test-run-outline> outline # [  102.407702] postgres[1259]: [1259] ERROR:  permission denied to create extension "uuid-ossp"
vm-test-run-outline> outline # [  102.418900] postgres[1259]: [1259] HINT:  Must be superuser to create this extension.
vm-test-run-outline> outline # [  102.424305] postgres[1259]: [1259] STATEMENT:  CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
vm-test-run-outline> outline # [  102.433822] outline-start[1090]: {"level":"warn","message":"Migration 20231120074257-add-column-id-to-user-permissions.js (up) failed: Original error: permission denied to create extension \"uuid-ossp\""}
``` 

I see two possible options: 

1. Emit a warning when `services.postgresql.package` is PostgreSQL 12 and add a changelog entry. In this case we can't backport this to 23.11.
2. Add a pre start unit that installs `uuid-ossp` when `services.postgresql.package` is PostgreSQL 12, this could be backported IMO.

@yrd @cab404 How do you feel about this?
