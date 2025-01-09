From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: fix test errors
Date: Thu, 09 Jan 2025 07:56:56 +0000
Message-ID: <371815.c2579379038@nixpkgs.nixlore.dev>
In-Reply-To: <371815@nixpkgs.nixlore.dev>
References: <371815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371815#issuecomment-2579379038
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chvp for clarity: the test is about recovering from a database *outage*, not recovering the database itself. Mainly related to fetching events when the db is down.

Test case (third party repo because it was what showed up looking for the test with google): https://mau.dev/leytilera/synapse/-/blob/v1.66.0/tests/storage/databases/main/test_events_worker.py#L197

Edit: just double checked, seems this test has not changed upstream since: https://github.com/element-hq/synapse/blob/HEAD/tests/storage/databases/main/test_events_worker.py#L345
