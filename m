From: "myypo" <myypo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] restate: 1.1.6 -> 1.2.1
Date: Mon, 03 Mar 2025 22:03:44 +0000
Message-ID: <382395.c2695669199@nixpkgs.nixlore.dev>
In-Reply-To: <382395@nixpkgs.nixlore.dev>
References: <382395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382395#issuecomment-2695669199
X-GitHub-Login: myypo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, sorry for missing it.

The tests seem to take a very long time to run indeed, I also see some of the logging ones failing on my Linux amd64 laptop before getting stuck. Will try to investigate what is going on with the failing tests later this week.
 

```
thread 'tests::three_logserver_readstream_with_trims' panicked at /build/source/crates/bifrost/src/loglet/loglet_tests.rs:396:9:

Value of: record.trim_gap_to_sequence_number()
Expected: is equal to Some(Lsn(10))
Actual: Some(Lsn(9)),
  which isn't equal to Some(Lsn(10))
Difference(-actual / +expected):
 Some(
     Lsn(
-        9,
+        10,
     ),
 )
  at crates/bifrost/src/loglet/loglet_tests.rs:396:9
```

```
thread 'providers::local_loglet::tests::local_loglet_append_after_seal_concurrent' panicked at crates/bifrost/src/loglet/loglet_tests.rs:585:5:
assertion failed: first_observed_seal > *all_committed.last().unwrap()
```
