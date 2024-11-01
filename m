From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.glances-api: 0.8.0 -> 0.9.0
Date: Fri, 01 Nov 2024 22:31:46 +0000
Message-ID: <352978.c2452674277@nixpkgs.nixlore.dev>
In-Reply-To: <352978@nixpkgs.nixlore.dev>
References: <352978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352978#issuecomment-2452674277
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you intend to delete or fix this test upstream?

I'm guessing that the error is happening because of changes in pytest-httpx between 0.30 and 0.32, maybe one of these two:

- Last registered matching response will not be reused by default anymore in case all matching responses have already been sent.
  - This behavior can be changed thanks to the new `pytest.mark.httpx_mock(can_send_already_matched_responses=True)` option.
  - The incentive behind this change is to spot regression if a request was issued more than the expected number of times.
- Tests will now fail at teardown by default if some requests were issued but were not matched.
  - This behavior can be changed thanks to the new `pytest.mark.httpx_mock(assert_all_requests_were_expected=False)` option.
  - The incentive behind this change is to spot unexpected requests in case code is swallowing `httpx.TimeoutException`.

(from https://github.com/Colin-b/pytest_httpx/blob/master/CHANGELOG.md#0320---2024-09-27)
