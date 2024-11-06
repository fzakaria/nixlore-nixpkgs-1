From: "sivizius" <sivizius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add `elapsed_sec` to `JunitXMLLogger`
Date: Wed, 06 Nov 2024 13:46:37 +0000
Message-ID: <354006.rc1831047925@nixpkgs.nixlore.dev>
In-Reply-To: <354006@nixpkgs.nixlore.dev>
References: <354006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354006#discussion_r1831047925
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/logger.py b/nixos/lib/test-driver/test_driver/logger.py
> @@ -77,9 +79,14 @@ def subtest(self, name: str, attributes: Dict[str, str] = {}) -> Iterator[None]:
> [...]
> +        tic = time.monotonic()
>          yield
> +        toc = time.monotonic()
>  
> +        time_difference = toc - tic
> +        self.tests[self.currentSubtest].total_secs = time_difference
>          self.currentSubtest = old_test
> +        self.tests[self.currentSubtest].nested_secs += time_difference

Nested subtests will be flatten, but due to https://github.com/kyrus/python-junit-xml/blob/master/junit_xml/__init__.py#L135, the total time is calculated as the sum of all subtests, thus the time of subtests must be calculated without the time of inner subtests.
