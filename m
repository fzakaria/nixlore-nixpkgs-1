From: "javierhonduco" <javierhonduco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_clickhouse_v24.3.2.23_=E2=86=92_v25.x?=
Date: Wed, 05 Mar 2025 17:22:46 +0000
Message-ID: <327700.c2701597200@nixpkgs.nixlore.dev>
In-Reply-To: <327700@nixpkgs.nixlore.dev>
References: <327700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327700#issuecomment-2701597200
X-GitHub-Login: javierhonduco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could not find the upstream bug yet but this is how it looks (it's pretty bad), but with the current nixpkgs version:

```sql
CREATE TABLE IF NOT EXISTS timing_info(
    created_at DateTime64(3)) 
ENGINE = MergeTree() 
PARTITION BY toDate(created_at) 
ORDER BY toUnixTimestamp(created_at);
```

```sql
INSERT INTO timing_info select now();
```

```sql
SELECT * FROM timing_info WHERE created_at BETWEEN toDateTime64(0, 3) AND toDateTime64(now(), 3);
```

Yields zero results where there should be the one above.
