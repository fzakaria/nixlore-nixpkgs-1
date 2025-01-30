From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] services.mysqlBackup: make singleTransaction configurable per database
Date: Thu, 30 Jan 2025 13:58:24 +0000
Message-ID: <377134.c2624591880@nixpkgs.nixlore.dev>
In-Reply-To: <377134@nixpkgs.nixlore.dev>
References: <377134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377134#issuecomment-2624591880
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note i could add:

```
{
    assertion = !(lib.isList cfg.singleTransaction) || lib.all (db: lib.elem db cfg.databases) cfg.singleTransaction;
    message = "All databases in singleTransaction must be included in the databases option";
  }
```

so check for noop inputs from user witch could be the cause of typos etc ...
