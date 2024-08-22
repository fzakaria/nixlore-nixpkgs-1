From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsv: init at 0.131.1
Date: Thu, 22 Aug 2024 21:34:42 +0000
Message-ID: <296424.c2305735076@nixpkgs.nixlore.dev>
In-Reply-To: <296424@nixpkgs.nixlore.dev>
References: <296424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296424#issuecomment-2305735076
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing tests are date-time parsing related. The test runs a variation of `qsv stats file.csv --dates-whitelist all --infer-dates -c -10240`.

The relevant slices of the strings that are different:

stats_cache_negative_threshold:
```
Got: 1970-01-01T00:00:00+00:00
Expected: 2022-01-08T01:10:44.411+00:00
```
stats_cache_negative_threshold_five:
```
Got: 2022-01-04T07:07:45.049+00:00 
Expected: 2022-01-04T07:07:45.050+00:00
```

I'm going to skip these and leave a note, but if anyone thinks this is solvable let me know.
