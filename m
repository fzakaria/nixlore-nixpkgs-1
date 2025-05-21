From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omnom: 0.3.0 -> 0.4.0; nixos/omnom: fix module
Date: Wed, 21 May 2025 14:39:57 +0000
Message-ID: <409314.c2898214730@nixpkgs.nixlore.dev>
In-Reply-To: <409314@nixpkgs.nixlore.dev>
References: <409314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409314#issuecomment-2898214730
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to work, it's not obvious how to actually use it though. Here’s what is required to create a user and log in without setting up SMTP:

```
% sudo omnom create-user misuzu test@test.com
YO

2025/05/21 17:27:56 github.com/asciimoo/omnom/model/migration.go:22 record not found
[0.251ms] [rows:0] SELECT `version` FROM `databases` ORDER BY `databases`.`id` LIMIT 1
2025-05-21T17:27:56+03:00 | INFO  | github.com/asciimoo/omnom/model/migration.go:29 > Migrating DB to version 1
2025-05-21T17:27:56+03:00 | INFO  | github.com/asciimoo/omnom/model/migration.go:29 > Migrating DB to version 2

2025/05/21 17:27:56 github.com/asciimoo/omnom/model/user.go:23 record not found
[0.092ms] [rows:0] SELECT * FROM `users` WHERE LOWER(username) == LOWER("misuzu") or LOWER(email) == LOWER("misuzu") ORDER BY `users`.`id` LIMIT 1
User misuzu successfully created
Visit 127.0.0.1:7331/login?token=969a67a6001f4e96bf62622ca21a941040b8f6b73969f3997da9f65d20c28e47 to sign in
```

Would be great to have this in the `meta.doc`
