From: "den-crane" <den-crane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_clickhouse_v24.3.2.23_=E2=86=92_v25.x?=
Date: Wed, 05 Mar 2025 20:33:13 +0000
Message-ID: <327700.c2702002196@nixpkgs.nixlore.dev>
In-Reply-To: <327700@nixpkgs.nixlore.dev>
References: <327700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327700#issuecomment-2702002196
X-GitHub-Login: den-crane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not the new problem, it was always like this for such TZ

```
$ TZ='America/New_York' clickhouse-local

ClickHouse local version 24.3.12.75 (official build).

CREATE TABLE IF NOT EXISTS timing_info( created_at DateTime64(3)) 
ENGINE = MergeTree() 
PARTITION BY toDate(created_at) 
ORDER BY toUnixTimestamp(created_at);

INSERT INTO timing_info select now();

SELECT * FROM timing_info WHERE created_at BETWEEN toDateTime64(0, 3) AND toDateTime64(now(), 3);
0 rows in set. Elapsed: 0.001 sec.
```

Let's break partition pruning via`identity`
```
SELECT * FROM timing_info WHERE identity(created_at) BETWEEN toDateTime64(0, 3) AND toDateTime64(now(), 3);
┌──────────────created_at─┐
│ 2025-03-05 15:31:21.000 │
└─────────────────────────┘
```

Use UTC, otherwise you have an overflow:

At datetime = 0, it was '1969-12-31 19:00:00.000 in New_York -> toDate( '1969-12-31 ') -> 2106-02-07
