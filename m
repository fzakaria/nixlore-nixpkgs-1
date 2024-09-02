From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mapproxy: 2.2.0 -> 3.0.1
Date: Mon, 02 Sep 2024 05:33:26 +0000
Message-ID: <338741.r2274706016@nixpkgs.nixlore.dev>
In-Reply-To: <338741@nixpkgs.nixlore.dev>
References: <338741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338741#pullrequestreview-2274706016
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff is good, tests are passing. Thank you @sikmir .


Manual testing:
```
./result/bin/mapproxy-seed --help
Usage: mapproxy-seed [options] seed_conf

Options:
  -h, --help            show this help message and exit
  -q, --quiet           reduce number of messages to stdout, repeat to disable
                        progress output
  -s SEED_FILE, --seed-conf=SEED_FILE
                        seed configuration
  -f CONF_FILE, --proxy-conf=CONF_FILE
                        proxy configuration
  -c CONCURRENCY, --concurrency=CONCURRENCY
                        number of parallel seed processes
  -n, --dry-run         do not seed, just print output
  -l N, --skip-geoms-for-last-levels=N
                        do not check for intersections between tiles and seed
                        geometries on the last N levels
  --skip-uncached       only treat tiles which are already present in the
                        cache. This can be used with the configuration entry
                        `refresh_before` to refresh only the existing cache.
  --summary             print summary with all seeding tasks and exit. does
                        not seed anything.
  -i, --interactive     print each task description and ask if it should be
                        seeded
  --seed=task1,task2,...
                        seed only the named tasks. cleanup is disabled unless
                        --cleanup is used. use ALL to select all tasks
  --cleanup=task1,task2,...
                        cleanup only the named tasks. seeding is disabled
                        unless --seed is used. use ALL to select all tasks
  --use-cache-lock      use locking to prevent multiple mapproxy-seed calls to
                        seed the same cache
  --continue            continue an aborted seed progress
  --progress-file=PROGRESS_FILE
                        filename for storing the seed progress (for --continue
                        option)
  --duration=DURATION   stop seeding after (120s, 15m, 4h, 0.5d, etc)
  --reseed-file=FILE    start of last re-seed
  --reseed-interval=DURATION
                        only start seeding if --reseed-file is older then
                        --reseed-interval
  --log-config=LOGGING_CONF
                        logging configuration
```

Reviewed-by: imincik <imincik@users.noreply.github.com>
